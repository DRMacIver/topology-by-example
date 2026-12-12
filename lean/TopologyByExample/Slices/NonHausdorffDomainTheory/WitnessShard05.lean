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
import TopologyByExample.Theorems.ClosedRetracts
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
import TopologyByExample.Theorems.LocalMoreMetric
import TopologyByExample.Theorems.LocalProperties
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
  propLogic30 _ _ _ Shared00.fact1246 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp26)) :=
  propLogic30 _ _ _ Shared00.fact1248 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact1243 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp26)) :=
  propLogic20 _ _ _ Shared01.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact855 Shared00.fact1240 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact887 Shared00.fact1252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact878 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic20 _ _ _ Shared03.fact835 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact874 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact838 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact837 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact856 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact870 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact853 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic30 _ _ _ Shared00.fact1237 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact871 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic20 _ _ _ Shared01.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp26)) :=
  propLogic20 _ _ _ Shared03.fact861 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp26)) :=
  propLogic30 _ _ _ Shared00.fact1239 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp26)) :=
  propLogic20 _ _ _ Shared03.fact866 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp26)) :=
  propLogic20 _ _ _ Shared03.fact876 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp26) :=
  propLogic24 _ _ _ Shared03.fact882 Shared00.fact1247 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp59) :=
  propLogic70 _ _ _ Shared02.fact211 Shared03.fact880 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp59) :=
  propLogic70 _ _ _ Shared03.fact422 Shared03.fact843 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic29 _ _ _ Shared02.fact1979 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp59)) :=
  propLogic31 _ _ _ Shared01.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp59) :=
  propLogic70 _ _ _ Shared03.fact423 Shared03.fact855 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic70 _ _ _ Shared02.fact1982 Shared03.fact887 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact878 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic31 _ _ _ Shared03.fact835 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact874 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact838 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact837 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact856 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact870 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact853 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact401 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact871 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic31 _ _ _ Shared01.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp59)) :=
  propLogic31 _ _ _ Shared03.fact861 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp59)) :=
  propLogic29 _ _ _ Shared03.fact419 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp59)) :=
  propLogic31 _ _ _ Shared03.fact866 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp59)) :=
  propLogic31 _ _ _ Shared03.fact876 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp59)) :=
  propLogic31 _ _ _ Shared03.fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp59) :=
  propLogic70 _ _ _ Shared03.fact457 Shared03.fact882 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic22 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp26)))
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
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact52 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h106 : Nonempty (sp26) := condition50
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact53 : ¬(T2Space (sp10)) :=
  have _h109 : Nonempty (sp26) := condition50
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact54 : TopologyByExample.DSpace (sp10) :=
  propLogic25 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact55 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic25 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact56 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic22 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact57 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic22 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact58 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic22 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact59 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic22 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact60 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic22 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact61 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic22 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact62 : CompactSpace (sp10) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact63 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic22 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact64 : ¬(PrespectralSpace (sp10)) :=
  propLogic22 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact65 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic22 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact66 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic22 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact67 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h138 : Nonempty (sp26) := condition50
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact68 : ¬(Finite (sp10)) :=
  propLogic22 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact69 : ¬(Countable (sp10)) :=
  propLogic22 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact70 : ¬(FirstCountableTopology (sp10)) :=
  propLogic22 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact71 : ¬(SecondCountableTopology (sp10)) :=
  propLogic22 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact72 : ¬(BaireSpace (sp10)) :=
  propLogic22 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact73 : T0Space (sp10) :=
  propLogic25 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact74 : TopologyByExample.TDSpace (sp33) :=
  propLogic25 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp59)))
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
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact78 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h161 : Nonempty (sp59) := condition76
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact79 : ¬(T2Space (sp33)) :=
  have _h164 : Nonempty (sp59) := condition76
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact80 : TopologyByExample.DSpace (sp33) :=
  propLogic25 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact81 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic25 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact82 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic22 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact83 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic22 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact84 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic22 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact85 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic22 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact86 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic22 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact87 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic22 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact88 : CompactSpace (sp33) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact89 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic22 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact90 : ¬(PrespectralSpace (sp33)) :=
  propLogic22 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact91 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic22 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact92 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic22 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h193 : Nonempty (sp59) := condition76
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact94 : ¬(Finite (sp33)) :=
  propLogic22 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact95 : ¬(Countable (sp33)) :=
  propLogic22 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact96 : ¬(FirstCountableTopology (sp33)) :=
  propLogic22 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact97 : ¬(SecondCountableTopology (sp33)) :=
  propLogic22 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact98 : ¬(BaireSpace (sp33)) :=
  propLogic22 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact99 : T0Space (sp33) :=
  propLogic25 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact100 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic29 _ _ _ Shared03.fact1807 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact101 : ¬(T1Space (sp56)) :=
  propLogic29 _ _ _ Shared03.fact1812 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic29 _ _ _ Shared02.fact1470 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(T2Space (sp56)) :=
  propLogic31 _ _ _ Shared01.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : TopologyByExample.DSpace (sp56) :=
  propLogic70 _ _ _ Shared03.fact1804 Shared03.fact855 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic70 _ _ _ Shared03.fact1791 Shared03.fact887 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact878 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic31 _ _ _ Shared03.fact835 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact874 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact838 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact837 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact856 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(CompactSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact870 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(PrespectralSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact853 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic70 _ _ _ Shared02.fact1466 Shared03.fact851 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact871 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic31 _ _ _ Shared01.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(Finite (sp56)) :=
  propLogic31 _ _ _ Shared03.fact861 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : ¬(Countable (sp56)) :=
  propLogic29 _ _ _ Shared02.fact1467 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : ¬(FirstCountableTopology (sp56)) :=
  propLogic31 _ _ _ Shared03.fact866 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact121 : ¬(SecondCountableTopology (sp56)) :=
  propLogic31 _ _ _ Shared03.fact876 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact122 : ¬(BaireSpace (sp56)) :=
  propLogic31 _ _ _ Shared03.fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact123 : T0Space (sp56) :=
  propLogic70 _ _ _ Shared03.fact1803 Shared03.fact882 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact124 : TopologyByExample.TDSpace (sp40) :=
  propLogic71 _ _ _ Shared03.fact366 Shared03.fact881 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact125 : ¬(T1Space (sp40)) :=
  propLogic69 _ _ _ Shared03.fact884 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact126 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact868 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact127 : ¬(T2Space (sp40)) :=
  propLogic69 _ _ _ Shared03.fact885 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact128 : TopologyByExample.DSpace (sp40) :=
  propLogic71 _ _ _ Shared03.fact330 Shared03.fact859 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact129 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic71 _ _ _ Shared01.fact873 Shared03.fact888 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact130 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact879 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact131 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic69 _ _ _ Shared03.fact836 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact132 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact875 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact133 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact839 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact134 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact849 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact135 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact857 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact136 : ¬(CompactSpace (sp40)) :=
  propLogic68 _ _ _ Shared03.fact304 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact137 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact869 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact138 : ¬(PrespectralSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact139 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic71 _ _ _ Shared01.fact846 Shared03.fact852 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact872 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact889 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact142 : ¬(Finite (sp40)) :=
  propLogic69 _ _ _ Shared03.fact862 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact143 : ¬(Countable (sp40)) :=
  propLogic68 _ _ _ Shared03.fact326 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact144 : ¬(FirstCountableTopology (sp40)) :=
  propLogic69 _ _ _ Shared03.fact867 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact145 : ¬(SecondCountableTopology (sp40)) :=
  propLogic69 _ _ _ Shared03.fact877 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact146 : ¬(BaireSpace (sp40)) :=
  propLogic69 _ _ _ Shared03.fact848 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact147 : T0Space (sp40) :=
  propLogic71 _ _ _ Shared03.fact373 Shared03.fact883 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact148 : TopologyByExample.TDSpace (sp73) :=
  propLogic71 _ _ _ Shared03.fact366 Shared03.fact880 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact149 : T1Space (sp73) :=
  propLogic71 _ _ _ Shared01.fact872 Shared03.fact843 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact150 : TopologyByExample.KCSpace (sp73) :=
  propLogic71 _ _ _ Shared01.fact845 Shared03.fact886 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact151 : ¬(T2Space (sp73)) :=
  propLogic69 _ _ _ Shared01.fact613 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact152 : TopologyByExample.DSpace (sp73) :=
  propLogic71 _ _ _ Shared03.fact330 Shared03.fact855 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact153 : TopologyByExample.WellFilteredSpace (sp73) :=
  propLogic71 _ _ _ Shared01.fact873 Shared03.fact887 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact154 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact878 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact155 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic69 _ _ _ Shared03.fact835 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact156 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact874 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact838 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact158 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact837 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact856 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : ¬(CompactSpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact870 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact161 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact162 : ¬(PrespectralSpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact853 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact163 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic71 _ _ _ Shared01.fact846 Shared03.fact851 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact164 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact871 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic69 _ _ _ Shared01.fact616 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(Finite (sp73)) :=
  propLogic69 _ _ _ Shared03.fact861 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact167 : ¬(Countable (sp73)) :=
  propLogic68 _ _ _ Shared03.fact326 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact168 : ¬(FirstCountableTopology (sp73)) :=
  propLogic69 _ _ _ Shared03.fact866 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact169 : ¬(SecondCountableTopology (sp73)) :=
  propLogic69 _ _ _ Shared03.fact876 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact170 : ¬(BaireSpace (sp73)) :=
  propLogic69 _ _ _ Shared03.fact847 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact171 : T0Space (sp73) :=
  propLogic71 _ _ _ Shared03.fact373 Shared03.fact882 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic22 _ _ fact100 («conditional_rule.open-extension-t-d» (X := (sp56)))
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
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact176 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h360 : Nonempty (sp56) := condition174
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact177 : ¬(T2Space (sp29)) :=
  have _h363 : Nonempty (sp56) := condition174
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact178 : TopologyByExample.DSpace (sp29) :=
  propLogic25 _ _ fact104 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact179 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic25 _ _ fact105 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact180 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic22 _ _ fact106 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact181 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic22 _ _ fact107 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic22 _ _ fact108 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact183 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic22 _ _ fact109 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact184 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic22 _ _ fact110 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact185 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic22 _ _ fact111 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact186 : CompactSpace (sp29) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact187 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic22 _ _ fact113 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact188 : ¬(PrespectralSpace (sp29)) :=
  propLogic22 _ _ fact114 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic25 _ _ fact115 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact190 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic22 _ _ fact116 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h392 : Nonempty (sp56) := condition174
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact192 : ¬(Finite (sp29)) :=
  propLogic22 _ _ fact118 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact193 : ¬(Countable (sp29)) :=
  propLogic22 _ _ fact119 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact194 : ¬(FirstCountableTopology (sp29)) :=
  propLogic22 _ _ fact120 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact195 : ¬(SecondCountableTopology (sp29)) :=
  propLogic22 _ _ fact121 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact196 : ¬(BaireSpace (sp29)) :=
  propLogic22 _ _ fact122 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact197 : T0Space (sp29) :=
  propLogic25 _ _ fact123 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact198 : TopologyByExample.TDSpace (sp43) :=
  propLogic25 _ _ fact148 («conditional_rule.open-extension-t-d» (X := (sp73)))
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
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact203 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h418 : Nonempty (sp73) := condition201
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact204 : ¬(T2Space (sp43)) :=
  have _h421 : Nonempty (sp73) := condition201
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact205 : TopologyByExample.DSpace (sp43) :=
  propLogic25 _ _ fact152 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact206 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic25 _ _ fact153 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact207 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic22 _ _ fact154 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact208 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic22 _ _ fact155 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic22 _ _ fact156 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact210 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic22 _ _ fact157 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact211 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic22 _ _ fact158 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact212 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic22 _ _ fact159 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact213 : CompactSpace (sp43) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact214 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic22 _ _ fact161 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact215 : ¬(PrespectralSpace (sp43)) :=
  propLogic22 _ _ fact162 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact216 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic25 _ _ fact163 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic22 _ _ fact164 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact218 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h450 : Nonempty (sp73) := condition201
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact219 : ¬(Finite (sp43)) :=
  propLogic22 _ _ fact166 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact220 : ¬(Countable (sp43)) :=
  propLogic22 _ _ fact167 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact221 : ¬(FirstCountableTopology (sp43)) :=
  propLogic22 _ _ fact168 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact222 : ¬(SecondCountableTopology (sp43)) :=
  propLogic22 _ _ fact169 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact223 : ¬(BaireSpace (sp43)) :=
  propLogic22 _ _ fact170 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact224 : T0Space (sp43) :=
  propLogic25 _ _ fact171 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact225 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1748 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(T1Space (sp18)) :=
  propLogic30 _ _ _ Shared00.fact1219 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic30 _ _ _ Shared00.fact1208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : ¬(T2Space (sp18)) :=
  propLogic20 _ _ _ Shared01.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : TopologyByExample.DSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact855 Shared00.fact1204 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic24 _ _ _ Shared03.fact887 Shared00.fact1222 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact878 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic20 _ _ _ Shared03.fact835 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact874 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact234 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact838 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact837 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact856 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : ¬(CompactSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact870 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact238 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : ¬(PrespectralSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact853 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact240 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic30 _ _ _ Shared02.fact1722 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact871 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic20 _ _ _ Shared01.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(Finite (sp18)) :=
  propLogic20 _ _ _ Shared03.fact861 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : Countable (sp18) :=
  propLogic24 _ _ _ Shared03.fact841 Shared02.fact1734 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact245 : ¬(FirstCountableTopology (sp18)) :=
  propLogic20 _ _ _ Shared03.fact866 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(SecondCountableTopology (sp18)) :=
  propLogic20 _ _ _ Shared03.fact876 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(BaireSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : T0Space (sp18) :=
  propLogic24 _ _ _ Shared03.fact882 Shared02.fact1750 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : TopologyByExample.TDSpace (sp55) :=
  propLogic70 _ _ _ Shared03.fact970 Shared03.fact880 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact250 : ¬(T1Space (sp55)) :=
  propLogic29 _ _ _ Shared03.fact971 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact251 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact965 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact252 : ¬(T2Space (sp55)) :=
  propLogic31 _ _ _ Shared01.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact253 : TopologyByExample.DSpace (sp55) :=
  propLogic70 _ _ _ Shared03.fact910 Shared03.fact855 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact254 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic70 _ _ _ Shared03.fact973 Shared03.fact887 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact255 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact878 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact256 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic31 _ _ _ Shared03.fact835 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact257 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact874 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact258 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact838 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact259 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact837 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact260 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact856 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact261 : ¬(CompactSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact870 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact262 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact263 : ¬(PrespectralSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact853 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact264 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic29 _ _ _ Shared03.fact890 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact265 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact871 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic31 _ _ _ Shared01.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact267 : ¬(Finite (sp55)) :=
  propLogic31 _ _ _ Shared03.fact861 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact268 : Countable (sp55) :=
  propLogic70 _ _ _ Shared03.fact916 Shared03.fact841 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact269 : ¬(FirstCountableTopology (sp55)) :=
  propLogic31 _ _ _ Shared03.fact866 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact270 : ¬(SecondCountableTopology (sp55)) :=
  propLogic31 _ _ _ Shared03.fact876 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact271 : ¬(BaireSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact272 : T0Space (sp55) :=
  propLogic70 _ _ _ Shared03.fact928 Shared03.fact882 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact273 : TopologyByExample.TDSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact1321 Shared03.fact880 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact274 : T1Space (sp49) :=
  propLogic70 _ _ _ Shared03.fact1309 Shared03.fact843 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact275 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact1680 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact276 : ¬(T2Space (sp49)) :=
  propLogic31 _ _ _ Shared01.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact277 : TopologyByExample.DSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact1310 Shared03.fact855 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact278 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact1691 Shared03.fact887 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact279 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact878 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact280 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic31 _ _ _ Shared03.fact835 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact281 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact874 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact282 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact838 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact283 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact837 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact284 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact856 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact285 : ¬(CompactSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact870 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact286 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact287 : ¬(PrespectralSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact853 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact288 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic29 _ _ _ Shared03.fact1296 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact289 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact871 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic31 _ _ _ Shared01.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact291 : ¬(Finite (sp49)) :=
  propLogic31 _ _ _ Shared03.fact861 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact292 : Countable (sp49) :=
  propLogic70 _ _ _ Shared03.fact1307 Shared03.fact841 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact293 : ¬(FirstCountableTopology (sp49)) :=
  propLogic31 _ _ _ Shared03.fact866 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact294 : ¬(SecondCountableTopology (sp49)) :=
  propLogic31 _ _ _ Shared03.fact876 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact295 : ¬(BaireSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact296 : T0Space (sp49) :=
  propLogic70 _ _ _ Shared03.fact1324 Shared03.fact882 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact297 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic22 _ _ fact225 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty (sp18) := by
  have h612 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := condition49
  let : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := h612
  have h611 : Nonempty (sp18) := inferInstance
  exact h611
private theorem fact299 : ¬(T1Space (sp6)) :=
  have _h613 : Nonempty (sp18) := condition298
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact300 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h616 : Nonempty (sp18) := condition298
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact301 : ¬(T2Space (sp6)) :=
  have _h619 : Nonempty (sp18) := condition298
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact302 : TopologyByExample.DSpace (sp6) :=
  propLogic25 _ _ fact229 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact303 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic25 _ _ fact230 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic22 _ _ fact231 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact305 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic22 _ _ fact232 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact306 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic22 _ _ fact233 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact307 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic22 _ _ fact234 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact308 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic22 _ _ fact235 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact309 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic22 _ _ fact236 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact310 : CompactSpace (sp6) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact311 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic22 _ _ fact238 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact312 : ¬(PrespectralSpace (sp6)) :=
  propLogic22 _ _ fact239 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact313 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic22 _ _ fact240 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact314 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic22 _ _ fact241 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h648 : Nonempty (sp18) := condition298
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact316 : ¬(Finite (sp6)) :=
  propLogic22 _ _ fact243 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact317 : Countable (sp6) :=
  propLogic25 _ _ fact244 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact318 : ¬(FirstCountableTopology (sp6)) :=
  propLogic22 _ _ fact245 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact319 : ¬(SecondCountableTopology (sp6)) :=
  propLogic22 _ _ fact246 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact320 : ¬(BaireSpace (sp6)) :=
  propLogic22 _ _ fact247 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact321 : T0Space (sp6) :=
  propLogic25 _ _ fact248 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact322 : TopologyByExample.TDSpace (sp28) :=
  propLogic25 _ _ fact249 («conditional_rule.open-extension-t-d» (X := (sp55)))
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
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact326 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h671 : Nonempty (sp55) := condition324
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact327 : ¬(T2Space (sp28)) :=
  have _h674 : Nonempty (sp55) := condition324
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact328 : TopologyByExample.DSpace (sp28) :=
  propLogic25 _ _ fact253 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact329 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic25 _ _ fact254 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic22 _ _ fact255 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact331 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic22 _ _ fact256 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic22 _ _ fact257 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic22 _ _ fact258 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic22 _ _ fact259 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact335 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic22 _ _ fact260 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact336 : CompactSpace (sp28) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact337 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic22 _ _ fact262 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact338 : ¬(PrespectralSpace (sp28)) :=
  propLogic22 _ _ fact263 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact339 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic22 _ _ fact264 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic22 _ _ fact265 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h703 : Nonempty (sp55) := condition324
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact342 : ¬(Finite (sp28)) :=
  propLogic22 _ _ fact267 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact343 : Countable (sp28) :=
  propLogic25 _ _ fact268 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact344 : ¬(FirstCountableTopology (sp28)) :=
  propLogic22 _ _ fact269 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact345 : ¬(SecondCountableTopology (sp28)) :=
  propLogic22 _ _ fact270 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact346 : ¬(BaireSpace (sp28)) :=
  propLogic22 _ _ fact271 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact347 : T0Space (sp28) :=
  propLogic25 _ _ fact272 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact348 : ¬(T1Space (sp48)) :=
  propLogic29 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic29 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact350 : ¬(T2Space (sp48)) :=
  propLogic31 _ _ _ Shared01.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact351 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic31 _ _ _ Shared01.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact352 : ¬(BaireSpace (sp48)) :=
  propLogic31 _ _ _ Shared03.fact847 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact353 : TopologyByExample.TDSpace (sp46) :=
  propLogic71 _ _ _ Shared03.fact1339 Shared03.fact881 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact354 : ¬(T1Space (sp46)) :=
  propLogic69 _ _ _ Shared03.fact884 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact355 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact868 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact356 : ¬(T2Space (sp46)) :=
  propLogic69 _ _ _ Shared03.fact885 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact357 : TopologyByExample.DSpace (sp46) :=
  propLogic71 _ _ _ Shared03.fact1335 Shared03.fact859 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact358 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic71 _ _ _ Shared03.fact1340 Shared03.fact888 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact359 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact879 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact360 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic69 _ _ _ Shared03.fact836 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact361 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact875 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact362 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact839 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact363 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact849 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact364 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact857 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact365 : ¬(CompactSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact504 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact366 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact869 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact367 : ¬(PrespectralSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact368 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic71 _ _ _ Shared03.fact1333 Shared03.fact852 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact369 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact872 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact370 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact889 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact371 : ¬(Finite (sp46)) :=
  propLogic69 _ _ _ Shared03.fact862 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact372 : Countable (sp46) :=
  propLogic71 _ _ _ Shared03.fact477 Shared03.fact858 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact373 : ¬(FirstCountableTopology (sp46)) :=
  propLogic69 _ _ _ Shared03.fact867 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact374 : ¬(SecondCountableTopology (sp46)) :=
  propLogic69 _ _ _ Shared03.fact877 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact375 : ¬(BaireSpace (sp46)) :=
  propLogic69 _ _ _ Shared03.fact848 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact376 : T0Space (sp46) :=
  propLogic71 _ _ _ Shared03.fact511 Shared03.fact883 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h782 : Nonempty (sp48) := condition378
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact381 : ¬(T2Space (sp23)) :=
  have _h785 : Nonempty (sp48) := condition378
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h788 : Nonempty (sp48) := condition378
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact383 : ¬(BaireSpace (sp23)) :=
  propLogic22 _ _ fact352 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact384 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic69 _ _ _ Shared02.fact1385 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact385 : ¬(T1Space (sp38)) :=
  propLogic69 _ _ _ Shared02.fact1388 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact386 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic69 _ _ _ Shared02.fact1381 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact387 : ¬(T2Space (sp38)) :=
  propLogic69 _ _ _ Shared02.fact1389 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact388 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic69 _ _ _ Shared02.fact1379 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact389 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic69 _ _ _ Shared02.fact1390 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact390 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic69 _ _ _ Shared02.fact1383 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact391 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact392 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact393 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact394 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic9 _ _ fact393 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact395 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic49 _ _ _ fact392 fact394 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact396 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact397 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic68 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact398 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.LocalMore.half_disc
private theorem fact399 : TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact398 (fun _ ↦ «conditional_rule.locally-metrizable-implies-locally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact400 : T1Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact399 (fun _ ↦ «conditional_rule.locally-hausdorff-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact401 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact400 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact402 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic23 _ _ _ fact401 fact396 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact403 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic68 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact404 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic23 _ _ _ fact401 fact396 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact405 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact404 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact406 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic68 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact407 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic68 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact408 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact409 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact410 : T25Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact409 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact411 : T2Space TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact410 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact412 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact413 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact414 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact413 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact415 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic11 _ _ _ fact411 fact414 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact416 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact417 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact412 fact416 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact418 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic68 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact419 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact420 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact421 : ¬(CompactSpace (sp38)) :=
  propLogic68 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact422 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic68 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact423 : TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.submetrizable-implies-strongly-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact424 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.strongly-kc-implies-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact425 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact426 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic9 _ _ fact425 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact427 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic45 _ _ _ fact424 fact426 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact428 : ¬(PrespectralSpace (sp38)) :=
  propLogic68 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic69 _ _ _ Shared02.fact1374 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic49 _ _ _ fact392 fact394 (fun _ _ ↦ «conditional_rule.noetherian-connected-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact431 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic68 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic68 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact433 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic9 _ _ fact420 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact434 : ¬(Finite (sp38)) :=
  propLogic68 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact435 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact436 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic48 _ _ fact435 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact437 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic9 _ _ fact436 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact438 : ¬(Countable (sp38)) :=
  propLogic68 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact439 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact440 : FirstCountableTopology (sp38) :=
  propLogic71 _ _ _ fact439 Shared02.fact1380 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact441 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact442 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic48 _ _ fact441 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact443 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic9 _ _ fact442 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact444 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic9 _ _ fact443 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact445 : ¬(SecondCountableTopology (sp38)) :=
  propLogic68 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : ¬(BaireSpace (sp38)) :=
  propLogic69 _ _ _ Shared02.fact1373 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : T0Space TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact400 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact448 : T0Space (sp38) :=
  propLogic71 _ _ _ fact447 Shared02.fact1386 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : TopologyByExample.TDSpace (sp54) :=
  propLogic71 _ _ _ fact401 Shared02.fact1416 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(T1Space (sp54)) :=
  propLogic69 _ _ _ Shared02.fact1419 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic69 _ _ _ Shared02.fact1409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(T2Space (sp54)) :=
  propLogic69 _ _ _ Shared02.fact1421 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic69 _ _ _ Shared02.fact1403 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic69 _ _ _ Shared02.fact1422 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic69 _ _ _ Shared02.fact1415 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic68 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic68 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic68 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic68 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic68 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : ¬(CompactSpace (sp54)) :=
  propLogic68 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic68 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact463 : ¬(PrespectralSpace (sp54)) :=
  propLogic68 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic69 _ _ _ Shared02.fact1398 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic68 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic68 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact467 : ¬(Finite (sp54)) :=
  propLogic68 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : ¬(Countable (sp54)) :=
  propLogic68 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact469 : FirstCountableTopology (sp54) :=
  propLogic71 _ _ _ fact439 Shared02.fact1407 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact470 : ¬(SecondCountableTopology (sp54)) :=
  propLogic68 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact471 : ¬(BaireSpace (sp54)) :=
  propLogic69 _ _ _ Shared02.fact1395 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact472 : T0Space (sp54) :=
  propLogic71 _ _ _ fact447 Shared02.fact1417 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact473 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic69 _ _ _ Shared03.fact454 («conditional_rule.sum-t-d» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : ¬(T1Space (sp19)) :=
  propLogic69 _ _ _ Shared03.fact1723 («conditional_rule.sum-t1» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic69 _ _ _ Shared00.fact1002 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : ¬(T2Space (sp19)) :=
  propLogic69 _ _ _ Shared00.fact1008 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact400 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact478 : TopologyByExample.DSpace (sp72) :=
  propLogic46 _ _ _ fact477 Shared03.fact334 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact479 : TopologyByExample.DSpace (sp19) :=
  propLogic71 _ _ _ fact478 Shared03.fact425 («conditional_rule.sum-d-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic69 _ _ _ Shared03.fact463 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic69 _ _ _ Shared03.fact451 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic69 _ _ _ Shared03.fact388 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact483 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic69 _ _ _ Shared03.fact445 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic69 _ _ _ Shared03.fact394 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact485 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic69 _ _ _ Shared03.fact398 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition486 : Nonempty TopologyByExample.HalfDisc := by
  have h982 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h982
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition487 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h984 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h984
private theorem fact488 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  have _h983 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h985 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic68 _ _ _ fact417 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact489 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic68 _ _ _ fact488 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(CompactSpace (sp72)) :=
  have _h990 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h991 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic68 _ _ _ fact420 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact491 : ¬(CompactSpace (sp19)) :=
  propLogic68 _ _ _ fact490 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : ¬(LocallyCompactSpace (sp72)) :=
  have _h996 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h997 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic137 _ _ _ fact416 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact493 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic68 _ _ _ fact492 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(PrespectralSpace (sp72)) :=
  have _h1002 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h1003 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic68 _ _ _ fact427 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact495 : ¬(PrespectralSpace (sp19)) :=
  propLogic68 _ _ _ fact494 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(TopologyByExample.CoherentSpace (sp72)) :=
  have _h1008 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h1009 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic81 _ _ _ _ _ Shared03.fact298 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact497 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic68 _ _ _ fact496 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  have _h1014 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h1015 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1137 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact499 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic68 _ _ _ fact498 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic69 _ _ _ Shared00.fact1011 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(Finite (sp19)) :=
  propLogic69 _ _ _ Shared03.fact428 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(Countable (sp72)) :=
  have _h1024 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h1025 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1126 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact503 : ¬(Countable (sp19)) :=
  propLogic68 _ _ _ fact502 («conditional_rule.sum-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : FirstCountableTopology (sp72) :=
  propLogic46 _ _ _ fact439 Shared03.fact1132 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact505 : FirstCountableTopology (sp19) :=
  propLogic71 _ _ _ fact504 Shared03.fact435 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact506 : ¬(SecondCountableTopology (sp72)) :=
  have _h1034 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic14 _ _ fact444 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact507 : ¬(SecondCountableTopology (sp19)) :=
  propLogic68 _ _ _ fact506 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : ¬(BaireSpace (sp19)) :=
  propLogic69 _ _ _ Shared00.fact989 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : T0Space (sp72) :=
  propLogic46 _ _ _ fact447 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact510 : T0Space (sp19) :=
  propLogic71 _ _ _ fact509 Shared03.fact458 («conditional_rule.sum-t0» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact511 : TopologyByExample.TDSpace (sp45) :=
  propLogic24 _ _ _ fact401 Shared02.fact1852 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : ¬(T1Space (sp45)) :=
  propLogic30 _ _ _ Shared02.fact1858 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic30 _ _ _ Shared01.fact1097 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : ¬(T2Space (sp45)) :=
  propLogic30 _ _ _ Shared01.fact1113 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : TopologyByExample.DSpace (sp45) :=
  propLogic24 _ _ _ fact477 Shared02.fact1840 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact516 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic30 _ _ _ Shared01.fact1114 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact517 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic30 _ _ _ Shared01.fact1104 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact518 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic20 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact519 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic20 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact520 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic20 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact521 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic20 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact522 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic20 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact523 : ¬(CompactSpace (sp45)) :=
  propLogic20 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact524 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic20 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact525 : ¬(PrespectralSpace (sp45)) :=
  propLogic20 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact526 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic30 _ _ _ Shared01.fact1077 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact527 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic20 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact528 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic20 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact529 : ¬(Finite (sp45)) :=
  propLogic20 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact530 : ¬(Countable (sp45)) :=
  propLogic20 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact531 : FirstCountableTopology (sp45) :=
  propLogic24 _ _ _ fact439 Shared02.fact1845 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact532 : ¬(SecondCountableTopology (sp45)) :=
  propLogic20 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact533 : ¬(BaireSpace (sp45)) :=
  propLogic30 _ _ _ Shared01.fact1075 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact534 : T0Space (sp45) :=
  propLogic24 _ _ _ fact447 Shared02.fact1856 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact535 : TopologyByExample.TDSpace (sp57) :=
  propLogic24 _ _ _ fact401 Shared03.fact1143 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : T1Space (sp57) :=
  propLogic24 _ _ _ fact400 Shared03.fact1145 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1135 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(T2Space (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1147 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : TopologyByExample.DSpace (sp57) :=
  propLogic24 _ _ _ fact477 Shared03.fact1128 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1148 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1142 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic20 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic20 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact544 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic20 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact545 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic20 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic20 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : ¬(CompactSpace (sp57)) :=
  propLogic20 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic20 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact549 : ¬(PrespectralSpace (sp57)) :=
  propLogic20 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact550 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1121 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic20 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic20 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact553 : ¬(Finite (sp57)) :=
  propLogic20 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact554 : ¬(Countable (sp57)) :=
  propLogic20 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact555 : FirstCountableTopology (sp57) :=
  propLogic24 _ _ _ fact439 Shared03.fact1133 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact556 : ¬(SecondCountableTopology (sp57)) :=
  propLogic20 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact557 : ¬(BaireSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1119 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact558 : T0Space (sp57) :=
  propLogic24 _ _ _ fact447 Shared03.fact1144 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact559 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic22 _ _ fact384 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition560 : Nonempty (sp38) := by
  have h1143 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h1143
  have h1142 : Nonempty (sp38) := inferInstance
  exact h1142
private theorem fact561 : ¬(T1Space (sp15)) :=
  have _h1144 : Nonempty (sp38) := condition560
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact562 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h1147 : Nonempty (sp38) := condition560
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact563 : ¬(T2Space (sp15)) :=
  have _h1150 : Nonempty (sp38) := condition560
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact564 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic22 _ _ fact388 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact565 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic22 _ _ fact389 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact566 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic22 _ _ fact390 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact567 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic22 _ _ fact397 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact568 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic22 _ _ fact403 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact569 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic22 _ _ fact406 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact570 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic22 _ _ fact407 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact571 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic22 _ _ fact418 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact572 : CompactSpace (sp15) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact573 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic22 _ _ fact422 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact574 : ¬(PrespectralSpace (sp15)) :=
  propLogic22 _ _ fact428 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact575 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic22 _ _ fact429 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact576 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic22 _ _ fact431 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact577 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h1179 : Nonempty (sp38) := condition560
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact578 : ¬(Finite (sp15)) :=
  propLogic22 _ _ fact434 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact579 : ¬(Countable (sp15)) :=
  propLogic22 _ _ fact438 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact580 : FirstCountableTopology (sp15) :=
  propLogic25 _ _ fact440 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact581 : ¬(SecondCountableTopology (sp15)) :=
  propLogic22 _ _ fact445 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact582 : ¬(BaireSpace (sp15)) :=
  propLogic22 _ _ fact446 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact583 : T0Space (sp15) :=
  propLogic25 _ _ fact448 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact584 : TopologyByExample.TDSpace (sp27) :=
  propLogic25 _ _ fact449 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition585 : Nonempty (sp54) := by
  have h1197 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h1197
  have h1196 : Nonempty (sp54) := inferInstance
  exact h1196
private theorem fact586 : ¬(T1Space (sp27)) :=
  have _h1198 : Nonempty (sp54) := condition585
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact587 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h1201 : Nonempty (sp54) := condition585
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact588 : ¬(T2Space (sp27)) :=
  have _h1204 : Nonempty (sp54) := condition585
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact589 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic22 _ _ fact453 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact590 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic22 _ _ fact454 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact591 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic22 _ _ fact455 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact592 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic22 _ _ fact456 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact593 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic22 _ _ fact457 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact594 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic22 _ _ fact458 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact595 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic22 _ _ fact459 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact596 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic22 _ _ fact460 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact597 : CompactSpace (sp27) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact598 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic22 _ _ fact462 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact599 : ¬(PrespectralSpace (sp27)) :=
  propLogic22 _ _ fact463 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact600 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic22 _ _ fact464 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact601 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic22 _ _ fact465 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact602 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h1233 : Nonempty (sp54) := condition585
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact603 : ¬(Finite (sp27)) :=
  propLogic22 _ _ fact467 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact604 : ¬(Countable (sp27)) :=
  propLogic22 _ _ fact468 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact605 : FirstCountableTopology (sp27) :=
  propLogic25 _ _ fact469 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact606 : ¬(SecondCountableTopology (sp27)) :=
  propLogic22 _ _ fact470 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact607 : ¬(BaireSpace (sp27)) :=
  propLogic22 _ _ fact471 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact608 : T0Space (sp27) :=
  propLogic25 _ _ fact472 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact609 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic22 _ _ fact473 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition610 : Nonempty (sp72) := by
  have h1252 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h1252
  have h1253 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1253
  have h1251 : Nonempty (sp72) := inferInstance
  exact h1251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition611 : Nonempty (sp19) := by
  have h1254 : Nonempty (sp72) := condition610
  let : Nonempty (sp72) := h1254
  have h1250 : Nonempty (sp19) := inferInstance
  exact h1250
private theorem fact612 : ¬(T1Space (sp7)) :=
  have _h1255 : Nonempty (sp19) := condition611
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact613 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1258 : Nonempty (sp19) := condition611
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact614 : ¬(T2Space (sp7)) :=
  have _h1261 : Nonempty (sp19) := condition611
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact615 : TopologyByExample.DSpace (sp7) :=
  propLogic25 _ _ fact479 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact616 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic22 _ _ fact480 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact617 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic22 _ _ fact481 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact618 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic22 _ _ fact482 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact619 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic22 _ _ fact483 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact620 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic22 _ _ fact484 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact621 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic22 _ _ fact485 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact622 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic22 _ _ fact489 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact623 : CompactSpace (sp7) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact624 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic22 _ _ fact493 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact625 : ¬(PrespectralSpace (sp7)) :=
  propLogic22 _ _ fact495 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact626 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic22 _ _ fact497 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic22 _ _ fact499 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1290 : Nonempty (sp19) := condition611
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact629 : ¬(Finite (sp7)) :=
  propLogic22 _ _ fact501 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact630 : ¬(Countable (sp7)) :=
  propLogic22 _ _ fact503 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact631 : FirstCountableTopology (sp7) :=
  propLogic25 _ _ fact505 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact632 : ¬(SecondCountableTopology (sp7)) :=
  propLogic22 _ _ fact507 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact633 : ¬(BaireSpace (sp7)) :=
  propLogic22 _ _ fact508 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact634 : T0Space (sp7) :=
  propLogic25 _ _ fact510 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact635 : TopologyByExample.TDSpace (sp31) :=
  propLogic25 _ _ fact535 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition636 : Nonempty (sp57) := by
  have h1308 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h1308
  have h1307 : Nonempty (sp57) := inferInstance
  exact h1307
private theorem fact637 : ¬(T1Space (sp31)) :=
  have _h1309 : Nonempty (sp57) := condition636
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact638 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1312 : Nonempty (sp57) := condition636
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact639 : ¬(T2Space (sp31)) :=
  have _h1315 : Nonempty (sp57) := condition636
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact640 : TopologyByExample.DSpace (sp31) :=
  propLogic25 _ _ fact539 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact641 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic22 _ _ fact540 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic22 _ _ fact541 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact643 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic22 _ _ fact542 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact644 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic22 _ _ fact543 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic22 _ _ fact544 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic22 _ _ fact545 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact647 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic22 _ _ fact546 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact648 : CompactSpace (sp31) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact649 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic22 _ _ fact548 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact650 : ¬(PrespectralSpace (sp31)) :=
  propLogic22 _ _ fact549 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact651 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic22 _ _ fact550 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact652 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic22 _ _ fact551 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact653 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1344 : Nonempty (sp57) := condition636
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact654 : ¬(Finite (sp31)) :=
  propLogic22 _ _ fact553 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact655 : ¬(Countable (sp31)) :=
  propLogic22 _ _ fact554 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact656 : FirstCountableTopology (sp31) :=
  propLogic25 _ _ fact555 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact657 : ¬(SecondCountableTopology (sp31)) :=
  propLogic22 _ _ fact556 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact658 : ¬(BaireSpace (sp31)) :=
  propLogic22 _ _ fact557 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact659 : T0Space (sp31) :=
  propLogic25 _ _ fact558 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact660 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic69 _ _ _ Shared03.fact454 («conditional_rule.sum-t-d» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : ¬(T1Space (sp17)) :=
  propLogic69 _ _ _ Shared03.fact1723 («conditional_rule.sum-t1» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic69 _ _ _ Shared00.fact1002 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(T2Space (sp17)) :=
  propLogic69 _ _ _ Shared00.fact1008 («conditional_rule.sum-t2» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : TopologyByExample.DSpace (sp70) :=
  propLogic46 _ _ _ Shared02.fact832 Shared03.fact334 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact665 : TopologyByExample.DSpace (sp17) :=
  propLogic71 _ _ _ fact664 Shared03.fact425 («conditional_rule.sum-d-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic69 _ _ _ Shared03.fact463 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic69 _ _ _ Shared03.fact451 («conditional_rule.sum-sober» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic69 _ _ _ Shared03.fact388 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic69 _ _ _ Shared03.fact445 («conditional_rule.sum-scott» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic69 _ _ _ Shared03.fact394 («conditional_rule.sum-b-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic69 _ _ _ Shared03.fact398 («conditional_rule.sum-c-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic46 _ _ _ Shared02.fact831 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact673 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic71 _ _ _ fact672 Shared03.fact413 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact674 : CompactSpace (sp70) :=
  propLogic46 _ _ _ Shared02.fact819 Shared03.fact1122 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact675 : CompactSpace (sp17) :=
  propLogic71 _ _ _ fact674 Shared03.fact405 («conditional_rule.sum-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact676 : LocallyCompactSpace (sp70) :=
  propLogic46 _ _ _ Shared02.fact830 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact677 : LocallyCompactSpace (sp17) :=
  propLogic71 _ _ _ fact676 Shared00.fact1003 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition678 : Nonempty TopologyByExample.Helly.Space := by
  have h1396 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1396
private theorem fact679 : ¬(PrespectralSpace (sp70)) :=
  have _h1397 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h1398 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic68 _ _ _ Shared02.fact827 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact680 : ¬(PrespectralSpace (sp17)) :=
  propLogic68 _ _ _ fact679 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact681 : ¬(TopologyByExample.CoherentSpace (sp70)) :=
  have _h1403 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h1404 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic81 _ _ _ _ _ Shared03.fact298 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact682 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic68 _ _ _ fact681 («conditional_rule.sum-coherent» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact683 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  have _h1409 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h1410 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1137 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact684 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic68 _ _ _ fact683 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic69 _ _ _ Shared00.fact1011 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact686 : ¬(Finite (sp17)) :=
  propLogic69 _ _ _ Shared03.fact428 («conditional_rule.sum-finite» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : ¬(Countable (sp70)) :=
  have _h1419 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h1420 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1126 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact688 : ¬(Countable (sp17)) :=
  propLogic68 _ _ _ fact687 («conditional_rule.sum-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact689 : FirstCountableTopology (sp70) :=
  propLogic46 _ _ _ Shared02.fact835 Shared03.fact1132 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact690 : FirstCountableTopology (sp17) :=
  propLogic71 _ _ _ fact689 Shared03.fact435 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact691 : ¬(SecondCountableTopology (sp70)) :=
  have _h1429 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic14 _ _ Shared02.fact833 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact692 : ¬(SecondCountableTopology (sp17)) :=
  propLogic68 _ _ _ fact691 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : ¬(BaireSpace (sp17)) :=
  propLogic69 _ _ _ Shared00.fact989 («conditional_rule.sum-baire» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact694 : T0Space (sp70) :=
  propLogic46 _ _ _ Shared02.fact839 Shared03.fact375 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact695 : T0Space (sp17) :=
  propLogic71 _ _ _ fact694 Shared03.fact458 («conditional_rule.sum-t0» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : TopologyByExample.TDSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact816 Shared02.fact1852 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact697 : ¬(T1Space (sp44)) :=
  propLogic30 _ _ _ Shared02.fact1858 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic30 _ _ _ Shared01.fact1097 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact699 : ¬(T2Space (sp44)) :=
  propLogic30 _ _ _ Shared01.fact1113 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact700 : TopologyByExample.DSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact832 Shared02.fact1840 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact701 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic30 _ _ _ Shared01.fact1114 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic30 _ _ _ Shared01.fact1104 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact703 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic20 _ _ _ Shared02.fact815 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact704 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic20 _ _ _ Shared02.fact838 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic20 _ _ _ Shared02.fact818 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic20 _ _ _ Shared02.fact817 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact707 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact831 Shared02.fact1826 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact708 : CompactSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact819 Shared01.fact1079 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact709 : LocallyCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared02.fact830 Shared01.fact1098 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact710 : ¬(PrespectralSpace (sp44)) :=
  propLogic20 _ _ _ Shared02.fact827 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact711 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic30 _ _ _ Shared01.fact1077 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic20 _ _ _ Shared02.fact837 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact713 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic20 _ _ _ Shared02.fact826 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact714 : ¬(Finite (sp44)) :=
  propLogic20 _ _ _ Shared02.fact834 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact715 : ¬(Countable (sp44)) :=
  propLogic20 _ _ _ Shared02.fact813 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact716 : FirstCountableTopology (sp44) :=
  propLogic24 _ _ _ Shared02.fact835 Shared02.fact1845 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact717 : ¬(SecondCountableTopology (sp44)) :=
  propLogic20 _ _ _ Shared02.fact833 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact718 : ¬(BaireSpace (sp44)) :=
  propLogic30 _ _ _ Shared01.fact1075 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact719 : T0Space (sp44) :=
  propLogic24 _ _ _ Shared02.fact839 Shared02.fact1856 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1135 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact721 : ¬(T2Space (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1147 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact722 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1148 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact723 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1142 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact724 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic20 _ _ _ Shared02.fact815 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact725 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic20 _ _ _ Shared02.fact838 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact726 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic20 _ _ _ Shared02.fact818 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact727 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic20 _ _ _ Shared02.fact817 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact728 : LocallyCompactSpace (sp52) :=
  propLogic24 _ _ _ Shared02.fact830 Shared03.fact1136 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact729 : ¬(PrespectralSpace (sp52)) :=
  propLogic20 _ _ _ Shared02.fact827 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact730 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1121 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact731 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic20 _ _ _ Shared02.fact837 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact732 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic20 _ _ _ Shared02.fact826 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact733 : ¬(Finite (sp52)) :=
  propLogic20 _ _ _ Shared02.fact834 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact734 : ¬(BaireSpace (sp52)) :=
  propLogic30 _ _ _ Shared03.fact1119 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact735 : ¬(TopologyByExample.TDSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact1741 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact736 : ¬(T1Space (sp77)) :=
  propLogic31 _ _ _ Shared02.fact1387 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact737 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic31 _ _ _ Shared01.fact1331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact738 : ¬(T2Space (sp77)) :=
  propLogic31 _ _ _ Shared01.fact1338 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact739 : ¬(TopologyByExample.DSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact895 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact740 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact933 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact741 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact923 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact742 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic29 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact743 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic29 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact744 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic29 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact745 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic29 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact746 : ¬(TopologyByExample.CoreCompactSpace (sp77)) :=
  propLogic29 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact747 : ¬(CompactSpace (sp77)) :=
  propLogic29 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact748 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic29 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact749 : ¬(PrespectralSpace (sp77)) :=
  propLogic29 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact750 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic1 _ _ fact424 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact751 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic70 _ _ _ fact750 Shared03.fact936 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact752 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic29 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact753 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic29 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact754 : ¬(Finite (sp77)) :=
  propLogic29 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact755 : ¬(Countable (sp77)) :=
  propLogic29 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact756 : FirstCountableTopology (sp77) :=
  propLogic70 _ _ _ fact439 Shared03.fact899 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact757 : ¬(SecondCountableTopology (sp77)) :=
  propLogic29 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact758 : ¬(BaireSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact922 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact759 : T0Space (sp77) :=
  propLogic70 _ _ _ fact447 Shared03.fact926 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact760 : TopologyByExample.TDSpace (sp78) :=
  propLogic70 _ _ _ fact401 Shared03.fact744 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact761 : ¬(T1Space (sp78)) :=
  propLogic31 _ _ _ Shared03.fact745 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact762 : ¬(TopologyByExample.KCSpace (sp78)) :=
  propLogic31 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact763 : ¬(T2Space (sp78)) :=
  propLogic31 _ _ _ Shared03.fact746 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact764 : ¬(TopologyByExample.DSpace (sp78)) :=
  propLogic31 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact765 : ¬(TopologyByExample.WellFilteredSpace (sp78)) :=
  propLogic31 _ _ _ Shared03.fact748 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact766 : ¬(TopologyByExample.SoberSpace (sp78)) :=
  propLogic31 _ _ _ Shared03.fact742 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact767 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic29 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact768 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  propLogic29 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact769 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic29 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact770 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic29 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact771 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  propLogic29 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact772 : ¬(CompactSpace (sp78)) :=
  propLogic29 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact773 : ¬(LocallyCompactSpace (sp78)) :=
  propLogic29 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact774 : ¬(PrespectralSpace (sp78)) :=
  propLogic29 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact775 : TopologyByExample.CoherentSpace (sp78) :=
  propLogic70 _ _ _ fact750 Shared03.fact729 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact776 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic29 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact777 : ¬(ZeroDimensionalSpace (sp78)) :=
  propLogic29 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact778 : ¬(Finite (sp78)) :=
  propLogic29 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact779 : ¬(Countable (sp78)) :=
  propLogic29 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : FirstCountableTopology (sp78) :=
  propLogic70 _ _ _ fact439 Shared03.fact737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact781 : ¬(SecondCountableTopology (sp78)) :=
  propLogic29 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact782 : ¬(BaireSpace (sp78)) :=
  propLogic31 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact783 : T0Space (sp78) :=
  propLogic70 _ _ _ fact447 Shared03.fact743 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact784 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact454 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : ¬(T1Space (sp61)) :=
  propLogic30 _ _ _ Shared03.fact1723 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic30 _ _ _ Shared00.fact1002 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(T2Space (sp61)) :=
  propLogic30 _ _ _ Shared00.fact1008 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : TopologyByExample.DSpace (sp61) :=
  propLogic24 _ _ _ fact477 Shared03.fact425 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact463 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact451 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic20 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic20 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic20 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic20 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic20 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact796 : ¬(CompactSpace (sp61)) :=
  propLogic20 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact797 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic20 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : ¬(PrespectralSpace (sp61)) :=
  propLogic20 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic24 _ _ _ fact750 Shared00.fact992 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic20 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic20 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(Finite (sp61)) :=
  propLogic20 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : ¬(Countable (sp61)) :=
  propLogic20 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : FirstCountableTopology (sp61) :=
  propLogic24 _ _ _ fact439 Shared03.fact435 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : ¬(SecondCountableTopology (sp61)) :=
  propLogic20 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : ¬(BaireSpace (sp61)) :=
  propLogic30 _ _ _ Shared00.fact989 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : T0Space (sp61) :=
  propLogic24 _ _ _ fact447 Shared03.fact458 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact808 : TopologyByExample.TDSpace (sp65) :=
  propLogic70 _ _ _ fact401 Shared03.fact797 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact809 : ¬(T1Space (sp65)) :=
  propLogic31 _ _ _ Shared03.fact799 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic31 _ _ _ Shared03.fact791 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact811 : ¬(T2Space (sp65)) :=
  propLogic31 _ _ _ Shared03.fact800 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact812 : TopologyByExample.DSpace (sp65) :=
  propLogic70 _ _ _ fact477 Shared03.fact788 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact813 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic31 _ _ _ Shared03.fact801 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact814 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic31 _ _ _ Shared03.fact795 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact815 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic29 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact816 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic29 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic29 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic29 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact819 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic29 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact820 : ¬(CompactSpace (sp65)) :=
  propLogic29 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact821 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic29 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact822 : ¬(PrespectralSpace (sp65)) :=
  propLogic29 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact823 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic70 _ _ _ fact750 Shared03.fact784 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic29 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic29 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact826 : ¬(Finite (sp65)) :=
  propLogic29 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact827 : ¬(Countable (sp65)) :=
  propLogic29 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact828 : FirstCountableTopology (sp65) :=
  propLogic70 _ _ _ fact439 Shared03.fact790 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact829 : ¬(SecondCountableTopology (sp65)) :=
  propLogic29 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact830 : ¬(BaireSpace (sp65)) :=
  propLogic31 _ _ _ Shared03.fact781 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact831 : T0Space (sp65) :=
  propLogic70 _ _ _ fact447 Shared03.fact798 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact832 : TopologyByExample.TDSpace (sp84) :=
  propLogic71 _ _ _ fact401 Shared03.fact796 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : T1Space (sp84) :=
  propLogic71 _ _ _ fact400 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(TopologyByExample.KCSpace (sp84)) :=
  propLogic69 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : ¬(T2Space (sp84)) :=
  propLogic69 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : TopologyByExample.DSpace (sp84) :=
  propLogic71 _ _ _ fact477 Shared03.fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : ¬(TopologyByExample.WellFilteredSpace (sp84)) :=
  propLogic69 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : ¬(TopologyByExample.SoberSpace (sp84)) :=
  propLogic69 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : ¬(AlexandrovDiscrete (sp84)) :=
  propLogic69 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : ¬(TopologyByExample.ScottTopologySpace (sp84)) :=
  propLogic69 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact841 : ¬(TopologyByExample.BSpace (sp84)) :=
  propLogic69 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : ¬(TopologyByExample.CSpace (sp84)) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : ¬(TopologyByExample.CoreCompactSpace (sp84)) :=
  propLogic68 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : ¬(CompactSpace (sp84)) :=
  propLogic68 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : ¬(LocallyCompactSpace (sp84)) :=
  propLogic68 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : ¬(PrespectralSpace (sp84)) :=
  propLogic68 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact847 : TopologyByExample.CoherentSpace (sp84) :=
  propLogic71 _ _ _ fact750 Shared03.fact783 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact848 : ¬(TopologicalSpace.NoetherianSpace (sp84)) :=
  propLogic68 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact849 : ¬(ZeroDimensionalSpace (sp84)) :=
  propLogic69 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact850 : ¬(Finite (sp84)) :=
  propLogic69 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact851 : ¬(Countable (sp84)) :=
  propLogic68 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact852 : FirstCountableTopology (sp84) :=
  propLogic71 _ _ _ fact439 Shared03.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact853 : ¬(SecondCountableTopology (sp84)) :=
  propLogic68 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact854 : ¬(BaireSpace (sp84)) :=
  propLogic69 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact855 : T0Space (sp84) :=
  propLogic71 _ _ _ fact447 Shared03.fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact856 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic22 _ _ fact735 («conditional_rule.open-extension-t-d» (X := (sp77)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition857 : Nonempty (sp77) := by
  have h1762 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h1762
  have h1761 : Nonempty (sp77) := inferInstance
  exact h1761
private theorem fact858 : ¬(T1Space (sp53)) :=
  have _h1763 : Nonempty (sp77) := condition857
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp77)))
private theorem fact859 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1766 : Nonempty (sp77) := condition857
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp77)))
private theorem fact860 : ¬(T2Space (sp53)) :=
  have _h1769 : Nonempty (sp77) := condition857
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp77)))
private theorem fact861 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic22 _ _ fact739 («conditional_rule.open-extension-d-space» (X := (sp77)))
private theorem fact862 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic22 _ _ fact740 («conditional_rule.open-extension-well-filtered» (X := (sp77)))
private theorem fact863 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic22 _ _ fact741 («conditional_rule.open-extension-sober» (X := (sp77)))
private theorem fact864 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic22 _ _ fact742 («conditional_rule.open-extension-alexandrov» (X := (sp77)))
private theorem fact865 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic22 _ _ fact743 («conditional_rule.open-extension-scott» (X := (sp77)))
private theorem fact866 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic22 _ _ fact744 («conditional_rule.open-extension-b-space» (X := (sp77)))
private theorem fact867 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic22 _ _ fact745 («conditional_rule.open-extension-c-space» (X := (sp77)))
private theorem fact868 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic22 _ _ fact746 («conditional_rule.open-extension-core-compact» (X := (sp77)))
private theorem fact869 : CompactSpace (sp53) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp77)))
private theorem fact870 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic22 _ _ fact748 («conditional_rule.open-extension-locally-compact» (X := (sp77)))
private theorem fact871 : ¬(PrespectralSpace (sp53)) :=
  propLogic22 _ _ fact749 («conditional_rule.open-extension-compact-open-basis» (X := (sp77)))
private theorem fact872 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic25 _ _ fact751 («conditional_rule.open-extension-coherent» (X := (sp77)))
private theorem fact873 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic22 _ _ fact752 («conditional_rule.open-extension-noetherian» (X := (sp77)))
private theorem fact874 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1798 : Nonempty (sp77) := condition857
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact875 : ¬(Finite (sp53)) :=
  propLogic22 _ _ fact754 («conditional_rule.open-extension-finite» (X := (sp77)))
private theorem fact876 : ¬(Countable (sp53)) :=
  propLogic22 _ _ fact755 («conditional_rule.open-extension-countable» (X := (sp77)))
private theorem fact877 : FirstCountableTopology (sp53) :=
  propLogic25 _ _ fact756 («conditional_rule.open-extension-first-countable» (X := (sp77)))
private theorem fact878 : ¬(SecondCountableTopology (sp53)) :=
  propLogic22 _ _ fact757 («conditional_rule.open-extension-second-countable» (X := (sp77)))
private theorem fact879 : ¬(BaireSpace (sp53)) :=
  propLogic22 _ _ fact758 («conditional_rule.open-extension-baire» (X := (sp77)))
private theorem fact880 : T0Space (sp53) :=
  propLogic25 _ _ fact759 («conditional_rule.open-extension-t0» (X := (sp77)))
private theorem fact881 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic22 _ _ fact784 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition882 : Nonempty (sp61) := by
  have h1816 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h1816
  have h1815 : Nonempty (sp61) := inferInstance
  exact h1815
private theorem fact883 : ¬(T1Space (sp35)) :=
  have _h1817 : Nonempty (sp61) := condition882
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact884 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1820 : Nonempty (sp61) := condition882
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact885 : ¬(T2Space (sp35)) :=
  have _h1823 : Nonempty (sp61) := condition882
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact886 : TopologyByExample.DSpace (sp35) :=
  propLogic25 _ _ fact788 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact887 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic22 _ _ fact789 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact888 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic22 _ _ fact790 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact889 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic22 _ _ fact791 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact890 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic22 _ _ fact792 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact891 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic22 _ _ fact793 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact892 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic22 _ _ fact794 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact893 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic22 _ _ fact795 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact894 : CompactSpace (sp35) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact895 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic22 _ _ fact797 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact896 : ¬(PrespectralSpace (sp35)) :=
  propLogic22 _ _ fact798 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact897 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic25 _ _ fact799 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact898 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic22 _ _ fact800 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact899 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1852 : Nonempty (sp61) := condition882
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact900 : ¬(Finite (sp35)) :=
  propLogic22 _ _ fact802 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact901 : ¬(Countable (sp35)) :=
  propLogic22 _ _ fact803 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact902 : FirstCountableTopology (sp35) :=
  propLogic25 _ _ fact804 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact903 : ¬(SecondCountableTopology (sp35)) :=
  propLogic22 _ _ fact805 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact904 : ¬(BaireSpace (sp35)) :=
  propLogic22 _ _ fact806 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact905 : T0Space (sp35) :=
  propLogic25 _ _ fact807 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact906 : TopologyByExample.TDSpace (sp66) :=
  propLogic25 _ _ fact832 («conditional_rule.open-extension-t-d» (X := (sp84)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition907 : Nonempty (sp84) := by
  have h1870 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h1870
  have h1869 : Nonempty (sp84) := inferInstance
  exact h1869
private theorem fact908 : ¬(T1Space (sp66)) :=
  have _h1871 : Nonempty (sp84) := condition907
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp84)))
private theorem fact909 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1874 : Nonempty (sp84) := condition907
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp84)))
private theorem fact910 : ¬(T2Space (sp66)) :=
  have _h1877 : Nonempty (sp84) := condition907
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp84)))
private theorem fact911 : TopologyByExample.DSpace (sp66) :=
  propLogic25 _ _ fact836 («conditional_rule.open-extension-d-space» (X := (sp84)))
private theorem fact912 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic22 _ _ fact837 («conditional_rule.open-extension-well-filtered» (X := (sp84)))
private theorem fact913 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic22 _ _ fact838 («conditional_rule.open-extension-sober» (X := (sp84)))
private theorem fact914 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic22 _ _ fact839 («conditional_rule.open-extension-alexandrov» (X := (sp84)))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic22 _ _ fact840 («conditional_rule.open-extension-scott» (X := (sp84)))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic22 _ _ fact841 («conditional_rule.open-extension-b-space» (X := (sp84)))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic22 _ _ fact842 («conditional_rule.open-extension-c-space» (X := (sp84)))
private theorem fact918 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic22 _ _ fact843 («conditional_rule.open-extension-core-compact» (X := (sp84)))
private theorem fact919 : CompactSpace (sp66) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp84)))
private theorem fact920 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic22 _ _ fact845 («conditional_rule.open-extension-locally-compact» (X := (sp84)))
private theorem fact921 : ¬(PrespectralSpace (sp66)) :=
  propLogic22 _ _ fact846 («conditional_rule.open-extension-compact-open-basis» (X := (sp84)))
private theorem fact922 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic25 _ _ fact847 («conditional_rule.open-extension-coherent» (X := (sp84)))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic22 _ _ fact848 («conditional_rule.open-extension-noetherian» (X := (sp84)))
private theorem fact924 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1906 : Nonempty (sp84) := condition907
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp84)))
private theorem fact925 : ¬(Finite (sp66)) :=
  propLogic22 _ _ fact850 («conditional_rule.open-extension-finite» (X := (sp84)))
private theorem fact926 : ¬(Countable (sp66)) :=
  propLogic22 _ _ fact851 («conditional_rule.open-extension-countable» (X := (sp84)))
private theorem fact927 : FirstCountableTopology (sp66) :=
  propLogic25 _ _ fact852 («conditional_rule.open-extension-first-countable» (X := (sp84)))
private theorem fact928 : ¬(SecondCountableTopology (sp66)) :=
  propLogic22 _ _ fact853 («conditional_rule.open-extension-second-countable» (X := (sp84)))
private theorem fact929 : ¬(BaireSpace (sp66)) :=
  propLogic22 _ _ fact854 («conditional_rule.open-extension-baire» (X := (sp84)))
private theorem fact930 : T0Space (sp66) :=
  propLogic25 _ _ fact855 («conditional_rule.open-extension-t0» (X := (sp84)))
private theorem fact931 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic30 _ _ _ Shared03.fact454 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact932 : ¬(T1Space (sp58)) :=
  propLogic30 _ _ _ Shared03.fact1723 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact933 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic30 _ _ _ Shared00.fact1002 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact934 : ¬(T2Space (sp58)) :=
  propLogic30 _ _ _ Shared00.fact1008 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact935 : TopologyByExample.DSpace (sp58) :=
  propLogic24 _ _ _ Shared02.fact832 Shared03.fact425 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact936 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic30 _ _ _ Shared03.fact463 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact937 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic30 _ _ _ Shared03.fact451 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact938 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic20 _ _ _ Shared02.fact815 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact939 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact838 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact940 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact818 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact941 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact817 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact942 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic24 _ _ _ Shared02.fact831 Shared03.fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact943 : CompactSpace (sp58) :=
  propLogic24 _ _ _ Shared02.fact819 Shared03.fact405 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact944 : LocallyCompactSpace (sp58) :=
  propLogic24 _ _ _ Shared02.fact830 Shared00.fact1003 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact945 : ¬(PrespectralSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact827 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact946 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ Shared02.fact820 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact947 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic24 _ _ _ fact946 Shared00.fact992 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact948 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact837 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact949 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact826 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact950 : ¬(Finite (sp58)) :=
  propLogic20 _ _ _ Shared02.fact834 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact951 : ¬(Countable (sp58)) :=
  propLogic20 _ _ _ Shared02.fact813 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact952 : FirstCountableTopology (sp58) :=
  propLogic24 _ _ _ Shared02.fact835 Shared03.fact435 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact953 : ¬(SecondCountableTopology (sp58)) :=
  propLogic20 _ _ _ Shared02.fact833 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact954 : ¬(BaireSpace (sp58)) :=
  propLogic30 _ _ _ Shared00.fact989 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact955 : T0Space (sp58) :=
  propLogic24 _ _ _ Shared02.fact839 Shared03.fact458 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact956 : TopologyByExample.TDSpace (sp83) :=
  propLogic71 _ _ _ Shared02.fact816 Shared03.fact796 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact957 : T1Space (sp83) :=
  propLogic71 _ _ _ Shared02.fact809 Shared03.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact958 : ¬(TopologyByExample.KCSpace (sp83)) :=
  propLogic69 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact959 : ¬(T2Space (sp83)) :=
  propLogic69 _ _ _ Shared03.fact15 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact960 : TopologyByExample.DSpace (sp83) :=
  propLogic71 _ _ _ Shared02.fact832 Shared03.fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact961 : ¬(TopologyByExample.WellFilteredSpace (sp83)) :=
  propLogic69 _ _ _ Shared03.fact7 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact962 : ¬(TopologyByExample.SoberSpace (sp83)) :=
  propLogic69 _ _ _ Shared03.fact8 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact963 : ¬(AlexandrovDiscrete (sp83)) :=
  propLogic69 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact964 : ¬(TopologyByExample.ScottTopologySpace (sp83)) :=
  propLogic69 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact965 : ¬(TopologyByExample.BSpace (sp83)) :=
  propLogic69 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact966 : ¬(TopologyByExample.CSpace (sp83)) :=
  propLogic69 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact967 : TopologyByExample.CoreCompactSpace (sp83) :=
  propLogic71 _ _ _ Shared02.fact831 Shared03.fact30 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact968 : CompactSpace (sp83) :=
  propLogic71 _ _ _ Shared02.fact819 Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact969 : LocallyCompactSpace (sp83) :=
  propLogic71 _ _ _ Shared02.fact830 Shared03.fact29 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact970 : ¬(PrespectralSpace (sp83)) :=
  propLogic68 _ _ _ Shared02.fact827 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact971 : TopologyByExample.CoherentSpace (sp83) :=
  propLogic71 _ _ _ fact946 Shared03.fact783 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact972 : ¬(TopologicalSpace.NoetherianSpace (sp83)) :=
  propLogic68 _ _ _ Shared02.fact837 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp83)) :=
  propLogic69 _ _ _ Shared03.fact26 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact974 : ¬(Finite (sp83)) :=
  propLogic69 _ _ _ Shared03.fact35 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact975 : ¬(Countable (sp83)) :=
  propLogic68 _ _ _ Shared02.fact813 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact976 : FirstCountableTopology (sp83) :=
  propLogic71 _ _ _ Shared02.fact835 Shared03.fact14 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact977 : ¬(SecondCountableTopology (sp83)) :=
  propLogic68 _ _ _ Shared02.fact833 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact978 : ¬(BaireSpace (sp83)) :=
  propLogic69 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact979 : T0Space (sp83) :=
  propLogic71 _ _ _ Shared02.fact839 Shared03.fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact980 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact981 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact982 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact981 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact983 : TopologyByExample.TDSpace (sp63) :=
  propLogic13 _ _ _ fact982 Shared03.fact1042 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition984 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h2025 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h2025
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition985 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2027 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2027
private theorem fact986 : ¬(T1Space (sp63)) :=
  have _h2026 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2028 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic31 _ _ _ Shared03.fact1222 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2031 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2032 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic120 _ _ _ Shared02.fact878 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact988 : ¬(T2Space (sp63)) :=
  have _h2035 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2036 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic31 _ _ _ Shared02.fact886 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact989 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact981 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact990 : TopologyByExample.DSpace (sp63) :=
  propLogic13 _ _ _ fact989 Shared03.fact1214 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact991 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact992 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact991 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact993 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic13 _ _ _ fact992 Shared03.fact1013 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact994 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact995 : TopologyByExample.SoberSpace (sp63) :=
  propLogic13 _ _ _ fact994 Shared03.fact1012 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact996 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact997 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact996 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact998 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2055 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2056 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact997 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic23 _ _ _ fact982 fact997 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1000 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2061 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2062 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic32 _ _ _ _ _ fact999 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1001 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic23 _ _ _ fact982 fact997 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1002 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1003 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2069 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2070 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact1002 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1004 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2073 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2074 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact1001 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1005 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact1006 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact1005 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1007 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic13 _ _ _ fact1006 Shared03.fact1026 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1008 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact1009 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact1008 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1010 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact1009 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1011 : ¬(CompactSpace (sp63)) :=
  have _h2085 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2086 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact1010 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1012 : LocallyCompactSpace (sp63) :=
  propLogic13 _ _ _ fact1005 Shared03.fact1009 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1013 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact1014 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact1015 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact1014 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1016 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic36 _ _ _ fact1013 fact1015 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1017 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic45 _ _ _ fact991 fact1016 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1018 : ¬(PrespectralSpace (sp63)) :=
  have _h2097 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2098 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact1017 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1019 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h2101 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2102 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic66 _ _ _ _ _ Shared03.fact1019 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1020 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic9 _ _ fact1010 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1021 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h2107 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2108 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact1020 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1022 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2111 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2112 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact1016 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1023 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic9 _ _ fact996 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1024 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact1023 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1025 : ¬(Finite (sp63)) :=
  have _h2119 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2120 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact1024 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1026 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact1027 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic34 _ _ _ fact981 fact1026 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1028 : ¬(Countable (sp63)) :=
  have _h2125 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2126 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact1027 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1029 : ¬(FirstCountableTopology (sp63)) :=
  have _h2129 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic14 _ _ fact996 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1030 : ¬(SecondCountableTopology (sp63)) :=
  have _h2132 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic14 _ _ fact1023 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1031 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact1005 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1032 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic13 _ _ _ fact980 fact1031 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1033 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic13 _ _ _ fact1032 fact1031 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1034 : BaireSpace (sp63) :=
  have _h2141 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  have _h2142 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic75 _ _ _ _ _ _ _ fact1033 Shared03.fact1009 Shared03.fact1013 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1035 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact981 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1036 : T0Space (sp63) :=
  propLogic13 _ _ _ fact1035 Shared03.fact1011 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1037 : TopologyByExample.TDSpace (sp71) :=
  propLogic8 _ _ fact982 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1038 : ¬(T1Space (sp71)) :=
  have _h2151 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1039 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h2154 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1040 : ¬(T2Space (sp71)) :=
  have _h2157 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1041 : TopologyByExample.DSpace (sp71) :=
  propLogic8 _ _ fact989 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1042 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic8 _ _ fact992 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1043 : TopologyByExample.SoberSpace (sp71) :=
  propLogic8 _ _ fact994 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1044 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic14 _ _ fact997 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1045 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic134 _ _ _ fact999 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1046 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic5 _ _ fact1002 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1047 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic5 _ _ fact1001 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1048 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic8 _ _ fact1006 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1049 : ¬(CompactSpace (sp71)) :=
  propLogic5 _ _ fact1010 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1050 : LocallyCompactSpace (sp71) :=
  propLogic8 _ _ fact1005 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1051 : ¬(PrespectralSpace (sp71)) :=
  propLogic5 _ _ fact1017 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1052 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact991 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1053 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic8 _ _ fact1052 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic5 _ _ fact1020 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1055 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h2188 : Nonempty TopologyByExample.GillmanJerisonLambda := condition984
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1056 : ¬(Finite (sp71)) :=
  propLogic5 _ _ fact1024 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1057 : ¬(Countable (sp71)) :=
  propLogic5 _ _ fact1027 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1058 : ¬(FirstCountableTopology (sp71)) :=
  propLogic5 _ _ fact996 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1059 : ¬(SecondCountableTopology (sp71)) :=
  propLogic5 _ _ fact1023 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1060 : BaireSpace (sp71) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1061 : T0Space (sp71) :=
  propLogic8 _ _ fact1035 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1062 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic22 _ _ fact225 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1063 : ¬(T1Space (sp4)) :=
  have _h2205 : Nonempty (sp18) := condition298
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact1064 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2208 : Nonempty (sp18) := condition298
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact1065 : ¬(T2Space (sp4)) :=
  have _h2211 : Nonempty (sp18) := condition298
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact1066 : TopologyByExample.DSpace (sp4) :=
  propLogic25 _ _ fact229 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1067 : TopologyByExample.WellFilteredSpace (sp4) :=
  propLogic25 _ _ fact230 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1068 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic22 _ _ fact231 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1069 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic21 _ _ fact232 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1070 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic28 _ _ _ fact233 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1071 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic22 _ _ fact234 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1072 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic22 _ _ fact235 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1073 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic22 _ _ fact236 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1074 : ¬(CompactSpace (sp4)) :=
  propLogic22 _ _ fact237 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1075 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic22 _ _ fact238 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1076 : ¬(PrespectralSpace (sp4)) :=
  propLogic22 _ _ fact239 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1077 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic22 _ _ fact240 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1078 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic22 _ _ fact241 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1079 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2240 : Nonempty (sp18) := condition298
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact1080 : ¬(Finite (sp4)) :=
  propLogic22 _ _ fact243 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1081 : Countable (sp4) :=
  propLogic25 _ _ fact244 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1082 : ¬(FirstCountableTopology (sp4)) :=
  propLogic22 _ _ fact245 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1083 : ¬(SecondCountableTopology (sp4)) :=
  propLogic22 _ _ fact246 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1084 : BaireSpace (sp4) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1085 : T0Space (sp4) :=
  propLogic25 _ _ fact248 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1086 : TopologyByExample.TDSpace (sp24) :=
  propLogic25 _ _ fact249 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1087 : ¬(T1Space (sp24)) :=
  have _h2257 : Nonempty (sp55) := condition324
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h2260 : Nonempty (sp55) := condition324
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1089 : ¬(T2Space (sp24)) :=
  have _h2263 : Nonempty (sp55) := condition324
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1090 : TopologyByExample.DSpace (sp24) :=
  propLogic25 _ _ fact253 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1091 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic25 _ _ fact254 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1092 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic22 _ _ fact255 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic21 _ _ fact256 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1094 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic28 _ _ _ fact257 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic22 _ _ fact258 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic22 _ _ fact259 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1097 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic22 _ _ fact260 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1098 : ¬(CompactSpace (sp24)) :=
  propLogic22 _ _ fact261 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1099 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic22 _ _ fact262 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1100 : ¬(PrespectralSpace (sp24)) :=
  propLogic22 _ _ fact263 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1101 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic22 _ _ fact264 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1102 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic22 _ _ fact265 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1103 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h2292 : Nonempty (sp55) := condition324
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1104 : ¬(Finite (sp24)) :=
  propLogic22 _ _ fact267 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1105 : Countable (sp24) :=
  propLogic25 _ _ fact268 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1106 : ¬(FirstCountableTopology (sp24)) :=
  propLogic22 _ _ fact269 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1107 : ¬(SecondCountableTopology (sp24)) :=
  propLogic22 _ _ fact270 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1108 : BaireSpace (sp24) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1109 : T0Space (sp24) :=
  propLogic25 _ _ fact272 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1110 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic5 _ _ fact297 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1111 : ¬(T1Space (sp0)) :=
  propLogic9 _ _ fact1110 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1112 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic5 _ _ fact313 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1113 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic9 _ _ fact1112 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1114 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1115 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2319 : Nonempty (sp18) := condition298
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp18)))
private theorem fact1116 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic14 _ _ fact1115 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1117 : ¬(T2Space (sp0)) :=
  propLogic3 _ _ _ fact1114 fact1116 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1118 : TopologyByExample.DSpace (sp0) :=
  propLogic8 _ _ fact302 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1119 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic8 _ _ fact303 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1120 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic5 _ _ fact304 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1121 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic14 _ _ fact305 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1122 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic134 _ _ _ fact306 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1123 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic5 _ _ fact307 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1124 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic5 _ _ fact308 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1125 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic5 _ _ fact309 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1126 : CompactSpace (sp0) :=
  propLogic8 _ _ fact310 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1127 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic5 _ _ fact311 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1128 : ¬(PrespectralSpace (sp0)) :=
  propLogic5 _ _ fact312 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1129 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic5 _ _ fact314 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1130 : LocallyPathConnectedSpace (sp0) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1131 : LocallyConnectedSpace (sp0) :=
  propLogic1 _ _ fact1130 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1132 : CountablyCompactSpace (sp6) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp18)))
private theorem fact1133 : CountablyCompactSpace (sp0) :=
  propLogic8 _ _ fact1132 («conditional_rule.closed-extension-countably-compact» (X := (sp6)))
private theorem fact1134 : ¬(FirstCountableTopology (sp0)) :=
  propLogic5 _ _ fact318 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1135 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic36 _ _ _ fact1133 fact1134 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1136 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic36 _ _ _ fact1131 fact1135 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1137 : ¬(Finite (sp0)) :=
  propLogic5 _ _ fact316 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1138 : Countable (sp0) :=
  propLogic8 _ _ fact317 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1139 : ¬(SecondCountableTopology (sp0)) :=
  propLogic5 _ _ fact319 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1140 : BaireSpace (sp0) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1141 : T0Space (sp0) :=
  propLogic8 _ _ fact321 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1142 : TopologyByExample.TDSpace (sp8) :=
  propLogic8 _ _ fact322 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1143 : Countable (sp8) :=
  propLogic8 _ _ fact343 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1144 : TopologyByExample.UltraconnectedSpace (sp28) :=
  propLogic6 _ («conditional_rule.open-extension-ultraconnected» (X := (sp55)))
private theorem fact1145 : TopologyByExample.UltraconnectedSpace (sp8) :=
  propLogic8 _ _ fact1144 («conditional_rule.closed-extension-ultraconnected» (X := (sp28)))
private theorem fact1146 : NormalSpace (sp8) :=
  propLogic1 _ _ fact1145 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp8)))
private theorem fact1147 : CountablyCompactSpace (sp28) :=
  propLogic6 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1148 : CountablyCompactSpace (sp8) :=
  propLogic8 _ _ fact1147 («conditional_rule.closed-extension-countably-compact» (X := (sp28)))
private theorem fact1149 : ¬(FirstCountableTopology (sp8)) :=
  propLogic5 _ _ fact344 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1150 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic36 _ _ _ fact1148 fact1149 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp8)))
private theorem fact1151 : ¬(T1Space (sp8)) :=
  propLogic53 _ _ _ _ fact1143 fact1146 fact1150 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp8)))
private theorem fact1152 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic5 _ _ fact339 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1153 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic9 _ _ fact1152 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1154 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1155 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h2400 : Nonempty (sp55) := condition324
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1156 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic14 _ _ fact1155 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1157 : ¬(T2Space (sp8)) :=
  propLogic3 _ _ _ fact1154 fact1156 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1158 : TopologyByExample.DSpace (sp8) :=
  propLogic8 _ _ fact328 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1159 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic8 _ _ fact329 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1160 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic5 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1161 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic14 _ _ fact331 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1162 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic134 _ _ _ fact332 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1163 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic5 _ _ fact333 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1164 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic5 _ _ fact334 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1165 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic5 _ _ fact335 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1166 : CompactSpace (sp8) :=
  propLogic8 _ _ fact336 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1167 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic5 _ _ fact337 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1168 : ¬(PrespectralSpace (sp8)) :=
  propLogic5 _ _ fact338 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1169 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic5 _ _ fact340 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1170 : LocallyPathConnectedSpace (sp8) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp28)))
private theorem fact1171 : LocallyConnectedSpace (sp8) :=
  propLogic1 _ _ fact1170 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp8)))
private theorem fact1172 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic36 _ _ _ fact1171 fact1150 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp8)))
private theorem fact1173 : ¬(Finite (sp8)) :=
  propLogic5 _ _ fact342 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1174 : ¬(SecondCountableTopology (sp8)) :=
  propLogic5 _ _ fact345 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1175 : BaireSpace (sp8) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1176 : T0Space (sp8) :=
  propLogic8 _ _ fact347 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1177 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic22 _ _ fact384 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1178 : ¬(T1Space (sp14)) :=
  have _h2445 : Nonempty (sp38) := condition560
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1179 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2448 : Nonempty (sp38) := condition560
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1180 : ¬(T2Space (sp14)) :=
  have _h2451 : Nonempty (sp38) := condition560
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1181 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic22 _ _ fact388 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1182 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic22 _ _ fact389 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1183 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic22 _ _ fact390 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1184 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic21 _ _ fact397 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1185 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic28 _ _ _ fact403 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1186 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic22 _ _ fact406 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1187 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic22 _ _ fact407 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1188 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic22 _ _ fact418 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1189 : ¬(CompactSpace (sp14)) :=
  propLogic22 _ _ fact421 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1190 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic22 _ _ fact422 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1191 : ¬(PrespectralSpace (sp14)) :=
  propLogic22 _ _ fact428 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1192 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic22 _ _ fact429 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1193 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic22 _ _ fact431 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1194 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2480 : Nonempty (sp38) := condition560
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1195 : ¬(Finite (sp14)) :=
  propLogic22 _ _ fact434 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1196 : ¬(Countable (sp14)) :=
  propLogic22 _ _ fact438 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1197 : FirstCountableTopology (sp14) :=
  propLogic25 _ _ fact440 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1198 : ¬(SecondCountableTopology (sp14)) :=
  propLogic22 _ _ fact445 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1199 : BaireSpace (sp14) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1200 : T0Space (sp14) :=
  propLogic25 _ _ fact448 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1201 : TopologyByExample.TDSpace (sp34) :=
  propLogic24 _ _ _ fact401 Shared02.fact1163 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1202 : ¬(T1Space (sp34)) :=
  propLogic30 _ _ _ Shared02.fact1166 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1203 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact1154 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1204 : ¬(T2Space (sp34)) :=
  propLogic30 _ _ _ Shared02.fact1168 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1205 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact1147 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1206 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact1169 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1207 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact1161 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1208 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic20 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1209 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic20 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1210 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic20 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1211 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic20 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1212 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic20 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1213 : ¬(CompactSpace (sp34)) :=
  propLogic20 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1214 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic20 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1215 : ¬(PrespectralSpace (sp34)) :=
  propLogic20 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1216 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic30 _ _ _ Shared02.fact1139 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1217 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic20 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1218 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic20 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1219 : ¬(Finite (sp34)) :=
  propLogic20 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1220 : ¬(Countable (sp34)) :=
  propLogic20 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1221 : FirstCountableTopology (sp34) :=
  propLogic24 _ _ _ fact439 Shared02.fact1152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1222 : ¬(SecondCountableTopology (sp34)) :=
  propLogic20 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1223 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact1224 : BaireSpace (sp34) :=
  propLogic24 _ _ _ fact1223 Shared02.fact1136 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1225 : T0Space (sp34) :=
  propLogic24 _ _ _ fact447 Shared02.fact1165 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1226 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic22 _ _ fact473 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1227 : ¬(T1Space (sp5)) :=
  have _h2545 : Nonempty (sp19) := condition611
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact1228 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2548 : Nonempty (sp19) := condition611
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact1229 : ¬(T2Space (sp5)) :=
  have _h2551 : Nonempty (sp19) := condition611
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact1230 : TopologyByExample.DSpace (sp5) :=
  propLogic25 _ _ fact479 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1231 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic22 _ _ fact480 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1232 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic22 _ _ fact481 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1233 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic21 _ _ fact482 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1234 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic28 _ _ _ fact483 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1235 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic22 _ _ fact484 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1236 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic22 _ _ fact485 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1237 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic22 _ _ fact489 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1238 : ¬(CompactSpace (sp5)) :=
  propLogic22 _ _ fact491 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1239 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic22 _ _ fact493 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1240 : ¬(PrespectralSpace (sp5)) :=
  propLogic22 _ _ fact495 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1241 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic22 _ _ fact497 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1242 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic22 _ _ fact499 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1243 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2580 : Nonempty (sp19) := condition611
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1244 : ¬(Finite (sp5)) :=
  propLogic22 _ _ fact501 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1245 : ¬(Countable (sp5)) :=
  propLogic22 _ _ fact503 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1246 : FirstCountableTopology (sp5) :=
  propLogic25 _ _ fact505 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1247 : ¬(SecondCountableTopology (sp5)) :=
  propLogic22 _ _ fact507 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1248 : BaireSpace (sp5) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1249 : T0Space (sp5) :=
  propLogic25 _ _ fact510 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1250 : TopologyByExample.TDSpace (sp25) :=
  propLogic25 _ _ fact535 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1251 : ¬(T1Space (sp25)) :=
  have _h2597 : Nonempty (sp57) := condition636
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1252 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2600 : Nonempty (sp57) := condition636
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1253 : ¬(T2Space (sp25)) :=
  have _h2603 : Nonempty (sp57) := condition636
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1254 : TopologyByExample.DSpace (sp25) :=
  propLogic25 _ _ fact539 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1255 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic22 _ _ fact540 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1256 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic22 _ _ fact541 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1257 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic21 _ _ fact542 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1258 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic28 _ _ _ fact543 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1259 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic22 _ _ fact544 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1260 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic22 _ _ fact545 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1261 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic22 _ _ fact546 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1262 : ¬(CompactSpace (sp25)) :=
  propLogic22 _ _ fact547 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1263 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic22 _ _ fact548 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1264 : ¬(PrespectralSpace (sp25)) :=
  propLogic22 _ _ fact549 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1265 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic22 _ _ fact550 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1266 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic22 _ _ fact551 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1267 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2632 : Nonempty (sp57) := condition636
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1268 : ¬(Finite (sp25)) :=
  propLogic22 _ _ fact553 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1269 : ¬(Countable (sp25)) :=
  propLogic22 _ _ fact554 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1270 : FirstCountableTopology (sp25) :=
  propLogic25 _ _ fact555 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1271 : ¬(SecondCountableTopology (sp25)) :=
  propLogic22 _ _ fact556 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1272 : BaireSpace (sp25) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1273 : T0Space (sp25) :=
  propLogic25 _ _ fact558 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1274 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic69 _ _ _ Shared01.fact1307 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : ¬(T1Space (sp47)) :=
  propLogic69 _ _ _ Shared01.fact1310 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic69 _ _ _ Shared01.fact1300 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : ¬(T2Space (sp47)) :=
  propLogic69 _ _ _ Shared01.fact1312 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : TopologyByExample.DSpace (sp47) :=
  propLogic71 _ _ _ fact477 Shared01.fact1296 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact424 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1280 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic71 _ _ _ fact1279 Shared01.fact1314 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : TopologyByExample.SoberSpace (sp47) :=
  propLogic71 _ _ _ fact412 Shared01.fact1306 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic68 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic68 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic68 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic68 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic68 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : ¬(CompactSpace (sp47)) :=
  propLogic68 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic68 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : ¬(PrespectralSpace (sp47)) :=
  propLogic68 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic69 _ _ _ Shared01.fact1290 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic68 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic68 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : ¬(Finite (sp47)) :=
  propLogic68 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1294 : ¬(Countable (sp47)) :=
  propLogic68 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1295 : FirstCountableTopology (sp47) :=
  propLogic71 _ _ _ fact439 Shared01.fact1298 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1296 : ¬(SecondCountableTopology (sp47)) :=
  propLogic68 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1297 : BaireSpace (sp47) :=
  propLogic71 _ _ _ fact1223 Shared01.fact1288 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1298 : T0Space (sp47) :=
  propLogic71 _ _ _ fact447 Shared01.fact1308 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1299 : TopologyByExample.TDSpace (sp69) :=
  propLogic13 _ _ _ fact401 Shared03.fact1042 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1300 : ¬(T1Space (sp69)) :=
  have _h2699 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2700 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic31 _ _ _ Shared03.fact1222 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1301 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h2703 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2704 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic120 _ _ _ Shared02.fact878 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1302 : ¬(T2Space (sp69)) :=
  have _h2707 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2708 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic31 _ _ _ Shared02.fact886 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1303 : TopologyByExample.DSpace (sp69) :=
  propLogic13 _ _ _ fact477 Shared03.fact1214 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1304 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic13 _ _ _ fact1279 Shared03.fact1013 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1305 : TopologyByExample.SoberSpace (sp69) :=
  propLogic13 _ _ _ fact412 Shared03.fact1012 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1306 : ¬(AlexandrovDiscrete (sp69)) :=
  have _h2717 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2718 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact396 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1307 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  have _h2721 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2722 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic32 _ _ _ _ _ fact402 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1308 : ¬(TopologyByExample.BSpace (sp69)) :=
  have _h2725 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2726 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact405 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1309 : ¬(TopologyByExample.CSpace (sp69)) :=
  have _h2729 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2730 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact404 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1310 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  have _h2733 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2734 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact417 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1311 : ¬(CompactSpace (sp69)) :=
  have _h2737 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2738 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact420 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1312 : ¬(LocallyCompactSpace (sp69)) :=
  have _h2741 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic72 _ _ _ fact416 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1313 : ¬(PrespectralSpace (sp69)) :=
  have _h2745 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2746 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact427 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1314 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  have _h2749 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2750 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic66 _ _ _ _ _ Shared03.fact1019 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1315 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  have _h2753 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2754 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact430 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1316 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h2757 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2758 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact426 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1317 : ¬(Finite (sp69)) :=
  have _h2761 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact433 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1318 : ¬(Countable (sp69)) :=
  have _h2765 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2766 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ fact437 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1319 : FirstCountableTopology (sp69) :=
  propLogic13 _ _ _ fact439 Shared03.fact1032 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1320 : ¬(SecondCountableTopology (sp69)) :=
  have _h2771 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic14 _ _ fact444 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1321 : BaireSpace (sp69) :=
  have _h2774 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic75 _ _ _ _ _ _ _ fact1223 Shared03.fact1009 Shared03.fact1013 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1322 : T0Space (sp69) :=
  propLogic13 _ _ _ fact447 Shared03.fact1011 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1323 : TopologyByExample.TDSpace (sp72) :=
  propLogic46 _ _ _ fact401 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1324 : T1Space (sp72) :=
  propLogic46 _ _ _ fact400 Shared03.fact333 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1325 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h2784 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2785 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic88 _ _ _ Shared03.fact1134 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1326 : ¬(T2Space (sp72)) :=
  have _h2788 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2789 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1146 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1327 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic46 _ _ _ fact1279 Shared02.fact1135 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1328 : TopologyByExample.SoberSpace (sp72) :=
  propLogic46 _ _ _ fact412 Shared02.fact1134 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(AlexandrovDiscrete (sp72)) :=
  have _h2796 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2797 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1114 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1330 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  have _h2800 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2801 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic86 _ _ _ _ _ Shared03.fact1139 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : ¬(TopologyByExample.BSpace (sp72)) :=
  have _h2804 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2805 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1117 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : ¬(TopologyByExample.CSpace (sp72)) :=
  have _h2808 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2809 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1116 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1333 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h2812 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2813 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1112 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1334 : ¬(Finite (sp72)) :=
  have _h2816 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2817 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1129 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1335 : BaireSpace (sp72) :=
  have _h2820 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h2821 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic80 _ _ _ _ _ _ _ fact1223 Shared03.fact319 Shared02.fact1135 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic5 _ _ fact559 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1337 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic5 _ _ fact564 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1338 : ¬(T1Space (sp2)) :=
  propLogic9 _ _ fact1337 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1339 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic5 _ _ fact575 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1340 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic9 _ _ fact1339 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1341 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp15)))
private theorem fact1342 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp15)) :=
  have _h2838 : Nonempty (sp38) := condition560
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1343 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic14 _ _ fact1342 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp15)))
private theorem fact1344 : ¬(T2Space (sp2)) :=
  propLogic3 _ _ _ fact1341 fact1343 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1345 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic5 _ _ fact565 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1346 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic5 _ _ fact566 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1347 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic14 _ _ fact567 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1348 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic134 _ _ _ fact568 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1349 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic5 _ _ fact569 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1350 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic5 _ _ fact570 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1351 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic5 _ _ fact571 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1352 : CompactSpace (sp2) :=
  propLogic8 _ _ fact572 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1353 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic5 _ _ fact573 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1354 : ¬(PrespectralSpace (sp2)) :=
  propLogic5 _ _ fact574 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1355 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic5 _ _ fact576 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1356 : LocallyPathConnectedSpace (sp2) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp15)))
private theorem fact1357 : LocallyConnectedSpace (sp2) :=
  propLogic1 _ _ fact1356 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1358 : LindelofSpace (sp15) :=
  propLogic6 _ («conditional_rule.open-extension-lindelof» (X := (sp38)))
private theorem fact1359 : LindelofSpace (sp2) :=
  propLogic8 _ _ fact1358 («conditional_rule.closed-extension-lindelof» (X := (sp15)))
private theorem fact1360 : ¬(HereditarilyLindelofSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact1361 : ¬(HereditarilyLindelofSpace (sp38)) :=
  propLogic68 _ _ _ fact1360 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1362 : ¬(HereditarilyLindelofSpace (sp15)) :=
  propLogic22 _ _ fact1361 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp38)))
private theorem fact1363 : ¬(HereditarilyLindelofSpace (sp2)) :=
  propLogic5 _ _ fact1362 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp15)))
private theorem fact1364 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic11 _ _ _ fact1359 fact1363 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp2)))
private theorem fact1365 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic36 _ _ _ fact1357 fact1364 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact1366 : ¬(Finite (sp2)) :=
  propLogic5 _ _ fact578 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1367 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact579 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1368 : FirstCountableTopology (sp2) :=
  propLogic8 _ _ fact580 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1369 : ¬(SecondCountableTopology (sp2)) :=
  propLogic5 _ _ fact581 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1370 : BaireSpace (sp2) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1371 : T0Space (sp2) :=
  propLogic8 _ _ fact583 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1372 : TopologyByExample.TDSpace (sp12) :=
  propLogic25 _ _ fact1201 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1373 : Nonempty (sp34) := by
  have h2900 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h2900
  have h2899 : Nonempty (sp34) := inferInstance
  exact h2899
private theorem fact1374 : ¬(T1Space (sp12)) :=
  have _h2901 : Nonempty (sp34) := condition1373
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1375 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2904 : Nonempty (sp34) := condition1373
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1376 : ¬(T2Space (sp12)) :=
  have _h2907 : Nonempty (sp34) := condition1373
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1377 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic22 _ _ fact1205 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1378 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic22 _ _ fact1206 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1379 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic22 _ _ fact1207 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1380 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic22 _ _ fact1208 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1381 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic22 _ _ fact1209 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1382 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic22 _ _ fact1210 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1383 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic22 _ _ fact1211 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1384 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic22 _ _ fact1212 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1385 : CompactSpace (sp12) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1386 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic22 _ _ fact1214 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1387 : ¬(PrespectralSpace (sp12)) :=
  propLogic22 _ _ fact1215 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1388 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic22 _ _ fact1216 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1389 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic22 _ _ fact1217 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1390 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2936 : Nonempty (sp34) := condition1373
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1391 : ¬(Finite (sp12)) :=
  propLogic22 _ _ fact1219 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1392 : ¬(Countable (sp12)) :=
  propLogic22 _ _ fact1220 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1393 : FirstCountableTopology (sp12) :=
  propLogic25 _ _ fact1221 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1394 : ¬(SecondCountableTopology (sp12)) :=
  propLogic22 _ _ fact1222 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1395 : BaireSpace (sp12) :=
  propLogic25 _ _ fact1224 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1396 : T0Space (sp12) :=
  propLogic25 _ _ fact1225 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1397 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic5 _ _ fact609 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1398 : ¬(T1Space (sp1)) :=
  propLogic9 _ _ fact1397 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1399 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic5 _ _ fact626 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1400 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic9 _ _ fact1399 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1401 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1402 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2963 : Nonempty (sp19) := condition611
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp19)))
private theorem fact1403 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic14 _ _ fact1402 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1404 : ¬(T2Space (sp1)) :=
  propLogic3 _ _ _ fact1401 fact1403 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1405 : TopologyByExample.DSpace (sp1) :=
  propLogic8 _ _ fact615 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1406 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic5 _ _ fact616 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1407 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic5 _ _ fact617 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1408 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ fact618 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1409 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic134 _ _ _ fact619 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1410 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic5 _ _ fact620 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1411 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic5 _ _ fact621 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1412 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic5 _ _ fact622 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1413 : CompactSpace (sp1) :=
  propLogic8 _ _ fact623 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1414 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic5 _ _ fact624 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1415 : ¬(PrespectralSpace (sp1)) :=
  propLogic5 _ _ fact625 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1416 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic5 _ _ fact627 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1417 : LocallyPathConnectedSpace (sp1) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp7)))
private theorem fact1418 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact1417 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1419 : LindelofSpace (sp7) :=
  propLogic6 _ («conditional_rule.open-extension-lindelof» (X := (sp19)))
private theorem fact1420 : LindelofSpace (sp1) :=
  propLogic8 _ _ fact1419 («conditional_rule.closed-extension-lindelof» (X := (sp7)))
private theorem fact1421 : ¬(HereditarilyLindelofSpace (sp72)) :=
  have _h3005 : Nonempty TopologyByExample.HalfDisc := condition486
  have _h3006 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic137 _ _ _ fact1360 («conditional_rule.product-hereditarily-lindelof-reflection» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1422 : ¬(HereditarilyLindelofSpace (sp19)) :=
  propLogic68 _ _ _ fact1421 («conditional_rule.sum-hereditarily-lindelof» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1423 : ¬(HereditarilyLindelofSpace (sp7)) :=
  propLogic22 _ _ fact1422 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp19)))
private theorem fact1424 : ¬(HereditarilyLindelofSpace (sp1)) :=
  propLogic5 _ _ fact1423 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp7)))
private theorem fact1425 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic11 _ _ _ fact1420 fact1424 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp1)))
private theorem fact1426 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic36 _ _ _ fact1418 fact1425 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1427 : ¬(Finite (sp1)) :=
  propLogic5 _ _ fact629 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1428 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact630 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1429 : FirstCountableTopology (sp1) :=
  propLogic8 _ _ fact631 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1430 : ¬(SecondCountableTopology (sp1)) :=
  propLogic5 _ _ fact632 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1431 : BaireSpace (sp1) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1432 : T0Space (sp1) :=
  propLogic8 _ _ fact634 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1433 : TopologyByExample.TDSpace (sp9) :=
  propLogic8 _ _ fact635 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact1434 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp31)))
private theorem fact1435 : PreconnectedSpace (sp9) :=
  propLogic1 _ _ fact1434 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1436 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic6 _ («conditional_rule.closed-extension-isolated-point» (X := (sp31)))
private theorem fact1437 : PreconnectedSpace (sp31) :=
  propLogic6 _ («conditional_rule.open-extension-connected» (X := (sp57)))
private theorem fact1438 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1439 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact1438 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1440 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic36 _ _ _ fact392 fact1439 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1441 : ¬(TotallyDisconnectedSpace (sp57)) :=
  propLogic20 _ _ _ fact1440 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1442 : ¬(TopologyByExample.HasDispersionPoint (sp31)) :=
  propLogic158 _ _ fact1441 («conditional_rule.open-extension-dispersion-point» (X := (sp57)))
private theorem fact1443 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1444 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic159 _ _ _ fact1443 fact441 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1445 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact1444 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1446 : ¬(CompletelyNormalSpace (sp57)) :=
  propLogic20 _ _ _ fact1445 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1447 : ¬(CompletelyNormalSpace (sp31)) :=
  propLogic22 _ _ fact1446 («conditional_rule.open-extension-completely-normal» (X := (sp57)))
private theorem fact1448 : ¬(TopologyByExample.BiconnectedSpace (sp31)) :=
  propLogic160 _ _ _ _ fact637 fact1442 fact1447 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp31)) (h1 := h1) (h3 := h3))
private theorem fact1449 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic161 _ _ _ fact1437 fact1448 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp31)))
private theorem fact1450 : ¬(Subsingleton (sp9)) :=
  propLogic9 _ _ fact1449 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp9)))
private theorem fact1451 : ¬(T1Space (sp9)) :=
  propLogic53 _ _ _ _ fact1435 fact1436 fact1450 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp9)))
private theorem fact1452 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic5 _ _ fact651 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1453 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic9 _ _ fact1452 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1454 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp31)) :=
  have _h3068 : Nonempty (sp57) := condition636
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1455 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic14 _ _ fact1454 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp31)))
private theorem fact1456 : ¬(T2Space (sp9)) :=
  propLogic3 _ _ _ fact1434 fact1455 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1457 : TopologyByExample.DSpace (sp9) :=
  propLogic8 _ _ fact640 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1458 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic5 _ _ fact641 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1459 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic5 _ _ fact642 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1460 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic14 _ _ fact643 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1461 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic134 _ _ _ fact644 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1462 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic5 _ _ fact645 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1463 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic5 _ _ fact646 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1464 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic5 _ _ fact647 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1465 : CompactSpace (sp9) :=
  propLogic8 _ _ fact648 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1466 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic5 _ _ fact649 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1467 : ¬(PrespectralSpace (sp9)) :=
  propLogic5 _ _ fact650 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1468 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic5 _ _ fact652 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1469 : LocallyPathConnectedSpace (sp9) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp31)))
private theorem fact1470 : LocallyConnectedSpace (sp9) :=
  propLogic1 _ _ fact1469 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1471 : LindelofSpace (sp31) :=
  propLogic6 _ («conditional_rule.open-extension-lindelof» (X := (sp57)))
private theorem fact1472 : LindelofSpace (sp9) :=
  propLogic8 _ _ fact1471 («conditional_rule.closed-extension-lindelof» (X := (sp31)))
private theorem fact1473 : ¬(HereditarilyLindelofSpace (sp57)) :=
  propLogic20 _ _ _ fact1360 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1474 : ¬(HereditarilyLindelofSpace (sp31)) :=
  propLogic22 _ _ fact1473 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp57)))
private theorem fact1475 : ¬(HereditarilyLindelofSpace (sp9)) :=
  propLogic5 _ _ fact1474 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp31)))
private theorem fact1476 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic11 _ _ _ fact1472 fact1475 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp9)))
private theorem fact1477 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ fact1470 fact1476 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp9)))
private theorem fact1478 : ¬(Finite (sp9)) :=
  propLogic5 _ _ fact654 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1479 : ¬(Countable (sp9)) :=
  propLogic5 _ _ fact655 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1480 : FirstCountableTopology (sp9) :=
  propLogic8 _ _ fact656 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1481 : ¬(SecondCountableTopology (sp9)) :=
  propLogic5 _ _ fact657 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1482 : BaireSpace (sp9) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1483 : T0Space (sp9) :=
  propLogic8 _ _ fact659 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1484 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic22 _ _ fact1274 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1485 : Nonempty (sp47) := by
  have h3130 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h3130
  have h3129 : Nonempty (sp47) := inferInstance
  exact h3129
private theorem fact1486 : ¬(T1Space (sp22)) :=
  have _h3131 : Nonempty (sp47) := condition1485
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact1487 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3134 : Nonempty (sp47) := condition1485
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact1488 : ¬(T2Space (sp22)) :=
  have _h3137 : Nonempty (sp47) := condition1485
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact1489 : TopologyByExample.DSpace (sp22) :=
  propLogic25 _ _ fact1278 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact1490 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic25 _ _ fact1280 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact1491 : TopologyByExample.SoberSpace (sp22) :=
  propLogic25 _ _ fact1281 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact1492 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic22 _ _ fact1282 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact1493 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic22 _ _ fact1283 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact1494 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic22 _ _ fact1284 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact1495 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic22 _ _ fact1285 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact1496 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic22 _ _ fact1286 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact1497 : CompactSpace (sp22) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact1498 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic22 _ _ fact1288 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact1499 : ¬(PrespectralSpace (sp22)) :=
  propLogic22 _ _ fact1289 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact1500 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic22 _ _ fact1290 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact1501 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic22 _ _ fact1291 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact1502 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3166 : Nonempty (sp47) := condition1485
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1503 : ¬(Finite (sp22)) :=
  propLogic22 _ _ fact1293 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact1504 : ¬(Countable (sp22)) :=
  propLogic22 _ _ fact1294 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact1505 : FirstCountableTopology (sp22) :=
  propLogic25 _ _ fact1295 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact1506 : ¬(SecondCountableTopology (sp22)) :=
  propLogic22 _ _ fact1296 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact1507 : BaireSpace (sp22) :=
  propLogic25 _ _ fact1297 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact1508 : T0Space (sp22) :=
  propLogic25 _ _ fact1298 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact1509 : TopologyByExample.TDSpace (sp42) :=
  propLogic25 _ _ fact1323 («conditional_rule.open-extension-t-d» (X := (sp72)))
private theorem fact1510 : ¬(T1Space (sp42)) :=
  have _h3183 : Nonempty (sp72) := condition610
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact1511 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3186 : Nonempty (sp72) := condition610
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact1512 : ¬(T2Space (sp42)) :=
  have _h3189 : Nonempty (sp72) := condition610
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact1513 : TopologyByExample.DSpace (sp42) :=
  propLogic25 _ _ fact478 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact1514 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic25 _ _ fact1327 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact1515 : TopologyByExample.SoberSpace (sp42) :=
  propLogic25 _ _ fact1328 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact1516 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic22 _ _ fact1329 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact1517 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic22 _ _ fact1330 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact1518 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic22 _ _ fact1331 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact1519 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic22 _ _ fact1332 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact1520 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic22 _ _ fact488 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact1521 : CompactSpace (sp42) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact1522 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic22 _ _ fact492 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact1523 : ¬(PrespectralSpace (sp42)) :=
  propLogic22 _ _ fact494 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact1524 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic22 _ _ fact496 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact1525 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic22 _ _ fact498 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact1526 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3218 : Nonempty (sp72) := condition610
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1527 : ¬(Finite (sp42)) :=
  propLogic22 _ _ fact1334 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact1528 : ¬(Countable (sp42)) :=
  propLogic22 _ _ fact502 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact1529 : FirstCountableTopology (sp42) :=
  propLogic25 _ _ fact504 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact1530 : ¬(SecondCountableTopology (sp42)) :=
  propLogic22 _ _ fact506 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact1531 : BaireSpace (sp42) :=
  propLogic25 _ _ fact1335 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact1532 : T0Space (sp42) :=
  propLogic25 _ _ fact509 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact1533 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic22 _ _ fact660 («conditional_rule.closed-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1534 : Nonempty (sp70) := by
  have h3237 : Nonempty TopologyByExample.Helly.Space := condition678
  let : Nonempty TopologyByExample.Helly.Space := h3237
  have h3238 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3238
  have h3236 : Nonempty (sp70) := inferInstance
  exact h3236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1535 : Nonempty (sp17) := by
  have h3239 : Nonempty (sp70) := condition1534
  let : Nonempty (sp70) := h3239
  have h3235 : Nonempty (sp17) := inferInstance
  exact h3235
private theorem fact1536 : ¬(T1Space (sp3)) :=
  have _h3240 : Nonempty (sp17) := condition1535
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp17)))
private theorem fact1537 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h3243 : Nonempty (sp17) := condition1535
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp17)))
private theorem fact1538 : ¬(T2Space (sp3)) :=
  have _h3246 : Nonempty (sp17) := condition1535
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp17)))
private theorem fact1539 : TopologyByExample.DSpace (sp3) :=
  propLogic25 _ _ fact665 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1540 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic22 _ _ fact666 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1541 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic22 _ _ fact667 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1542 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic21 _ _ fact668 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1543 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic28 _ _ _ fact669 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1544 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic22 _ _ fact670 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1545 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic22 _ _ fact671 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1546 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic25 _ _ fact673 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1547 : CompactSpace (sp3) :=
  propLogic25 _ _ fact675 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1548 : LocallyCompactSpace (sp3) :=
  propLogic25 _ _ fact677 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1549 : ¬(PrespectralSpace (sp3)) :=
  propLogic22 _ _ fact680 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1550 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic22 _ _ fact682 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1551 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic22 _ _ fact684 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1552 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h3275 : Nonempty (sp17) := condition1535
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact1553 : ¬(Finite (sp3)) :=
  propLogic22 _ _ fact686 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1554 : ¬(Countable (sp3)) :=
  propLogic22 _ _ fact688 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1555 : FirstCountableTopology (sp3) :=
  propLogic25 _ _ fact690 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1556 : ¬(SecondCountableTopology (sp3)) :=
  propLogic22 _ _ fact692 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1557 : BaireSpace (sp3) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1558 : T0Space (sp3) :=
  propLogic25 _ _ fact695 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1559 : TopologyByExample.TDSpace (sp20) :=
  propLogic25 _ _ Shared02.fact1566 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1560 : Nonempty (sp52) := by
  have h3293 : Nonempty TopologyByExample.Helly.Space := condition678
  let : Nonempty TopologyByExample.Helly.Space := h3293
  have h3292 : Nonempty (sp52) := inferInstance
  exact h3292
private theorem fact1561 : ¬(T1Space (sp20)) :=
  have _h3294 : Nonempty (sp52) := condition1560
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1562 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3297 : Nonempty (sp52) := condition1560
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1563 : ¬(T2Space (sp20)) :=
  have _h3300 : Nonempty (sp52) := condition1560
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1564 : TopologyByExample.DSpace (sp20) :=
  propLogic25 _ _ Shared02.fact1561 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1565 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic22 _ _ fact722 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1566 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic22 _ _ fact723 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1567 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic21 _ _ fact724 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1568 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic28 _ _ _ fact725 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1569 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic22 _ _ fact726 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1570 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic22 _ _ fact727 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1571 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic25 _ _ Shared02.fact1558 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1572 : CompactSpace (sp20) :=
  propLogic25 _ _ Shared02.fact1556 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1573 : LocallyCompactSpace (sp20) :=
  propLogic25 _ _ fact728 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1574 : ¬(PrespectralSpace (sp20)) :=
  propLogic22 _ _ fact729 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1575 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic22 _ _ fact730 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1576 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic22 _ _ fact731 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1577 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3329 : Nonempty (sp52) := condition1560
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1578 : ¬(Finite (sp20)) :=
  propLogic22 _ _ fact733 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1579 : ¬(Countable (sp20)) :=
  propLogic22 _ _ Shared02.fact1559 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1580 : FirstCountableTopology (sp20) :=
  propLogic25 _ _ Shared02.fact1563 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1581 : ¬(SecondCountableTopology (sp20)) :=
  propLogic22 _ _ Shared02.fact1564 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1582 : BaireSpace (sp20) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1583 : T0Space (sp20) :=
  propLogic25 _ _ Shared02.fact1568 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1584 : TopologyByExample.TDSpace (sp68) :=
  propLogic13 _ _ _ Shared02.fact816 Shared03.fact1042 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1585 : ¬(T1Space (sp68)) :=
  have _h3346 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3347 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic31 _ _ _ Shared03.fact1222 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1586 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h3350 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3351 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic120 _ _ _ Shared02.fact878 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1587 : ¬(T2Space (sp68)) :=
  have _h3354 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3355 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic31 _ _ _ Shared02.fact886 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1588 : TopologyByExample.DSpace (sp68) :=
  propLogic13 _ _ _ Shared02.fact832 Shared03.fact1214 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1589 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ Shared02.fact820 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1590 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic13 _ _ _ fact1589 Shared03.fact1013 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1591 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ Shared02.fact808 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact1592 : TopologyByExample.SoberSpace (sp68) :=
  propLogic13 _ _ _ fact1591 Shared03.fact1012 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1593 : ¬(AlexandrovDiscrete (sp68)) :=
  have _h3368 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3369 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ Shared02.fact815 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1594 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  have _h3372 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3373 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic32 _ _ _ _ _ Shared02.fact838 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1595 : ¬(TopologyByExample.BSpace (sp68)) :=
  have _h3376 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3377 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ Shared02.fact818 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1596 : ¬(TopologyByExample.CSpace (sp68)) :=
  have _h3380 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3381 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ Shared02.fact817 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1597 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic13 _ _ _ Shared02.fact831 Shared03.fact1026 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1598 : CompactSpace (sp68) :=
  propLogic13 _ _ _ Shared02.fact819 Shared03.fact1021 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1599 : LocallyCompactSpace (sp68) :=
  propLogic13 _ _ _ Shared02.fact830 Shared03.fact1009 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1600 : ¬(PrespectralSpace (sp68)) :=
  have _h3390 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3391 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ Shared02.fact827 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1601 : ¬(TopologyByExample.CoherentSpace (sp68)) :=
  have _h3394 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3395 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic66 _ _ _ _ _ Shared03.fact1019 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1602 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  have _h3398 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3399 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ Shared02.fact837 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1603 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h3402 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3403 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ Shared02.fact826 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1604 : ¬(Finite (sp68)) :=
  have _h3406 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3407 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ Shared02.fact834 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1605 : ¬(Countable (sp68)) :=
  have _h3410 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3411 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic29 _ _ _ Shared02.fact813 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1606 : FirstCountableTopology (sp68) :=
  propLogic13 _ _ _ Shared02.fact835 Shared03.fact1032 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1607 : ¬(SecondCountableTopology (sp68)) :=
  have _h3416 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic14 _ _ Shared02.fact833 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1608 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ Shared02.fact819 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1609 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic13 _ _ _ fact1608 Shared02.fact829 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1610 : BaireSpace (sp68) :=
  have _h3423 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3424 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition985
  propLogic75 _ _ _ _ _ _ _ fact1609 Shared03.fact1009 Shared03.fact1013 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1611 : T0Space (sp68) :=
  propLogic13 _ _ _ Shared02.fact839 Shared03.fact1011 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1612 : TopologyByExample.TDSpace (sp70) :=
  propLogic46 _ _ _ Shared02.fact816 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1613 : T1Space (sp70) :=
  propLogic46 _ _ _ Shared02.fact809 Shared03.fact333 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1614 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h3433 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3434 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic88 _ _ _ Shared03.fact1134 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1615 : ¬(T2Space (sp70)) :=
  have _h3437 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3438 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1146 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1616 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic46 _ _ _ fact1589 Shared02.fact1135 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1617 : TopologyByExample.SoberSpace (sp70) :=
  propLogic46 _ _ _ fact1591 Shared02.fact1134 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1618 : ¬(AlexandrovDiscrete (sp70)) :=
  have _h3445 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3446 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1114 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1619 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  have _h3449 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3450 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic86 _ _ _ _ _ Shared03.fact1139 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1620 : ¬(TopologyByExample.BSpace (sp70)) :=
  have _h3453 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3454 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1117 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1621 : ¬(TopologyByExample.CSpace (sp70)) :=
  have _h3457 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3458 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1116 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1622 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h3461 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3462 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1112 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1623 : ¬(Finite (sp70)) :=
  have _h3465 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3466 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic69 _ _ _ Shared03.fact1129 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1624 : BaireSpace (sp70) :=
  have _h3469 : Nonempty TopologyByExample.Helly.Space := condition678
  have _h3470 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic80 _ _ _ _ _ _ _ fact1609 Shared03.fact319 Shared02.fact1135 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1625 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic22 _ _ fact735 («conditional_rule.closed-extension-t-d» (X := (sp77)))
private theorem fact1626 : ¬(T1Space (sp50)) :=
  have _h3475 : Nonempty (sp77) := condition857
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp77)))
private theorem fact1627 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3478 : Nonempty (sp77) := condition857
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp77)))
private theorem fact1628 : ¬(T2Space (sp50)) :=
  have _h3481 : Nonempty (sp77) := condition857
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp77)))
private theorem fact1629 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic22 _ _ fact739 («conditional_rule.closed-extension-d-space» (X := (sp77)))
private theorem fact1630 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic22 _ _ fact740 («conditional_rule.closed-extension-well-filtered» (X := (sp77)))
private theorem fact1631 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic22 _ _ fact741 («conditional_rule.closed-extension-sober» (X := (sp77)))
private theorem fact1632 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic21 _ _ fact742 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp77)))
private theorem fact1633 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic28 _ _ _ fact743 («conditional_rule.closed-extension-scott» (X := (sp77)))
private theorem fact1634 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic22 _ _ fact744 («conditional_rule.closed-extension-b-space» (X := (sp77)))
private theorem fact1635 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic22 _ _ fact745 («conditional_rule.closed-extension-c-space» (X := (sp77)))
private theorem fact1636 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic22 _ _ fact746 («conditional_rule.closed-extension-core-compact» (X := (sp77)))
private theorem fact1637 : ¬(CompactSpace (sp50)) :=
  propLogic22 _ _ fact747 («conditional_rule.closed-extension-compact» (X := (sp77)))
private theorem fact1638 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic22 _ _ fact748 («conditional_rule.closed-extension-locally-compact» (X := (sp77)))
private theorem fact1639 : ¬(PrespectralSpace (sp50)) :=
  propLogic22 _ _ fact749 («conditional_rule.closed-extension-compact-open-basis» (X := (sp77)))
private theorem fact1640 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic25 _ _ fact751 («conditional_rule.closed-extension-coherent» (X := (sp77)))
private theorem fact1641 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic22 _ _ fact752 («conditional_rule.closed-extension-noetherian» (X := (sp77)))
private theorem fact1642 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3510 : Nonempty (sp77) := condition857
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact1643 : ¬(Finite (sp50)) :=
  propLogic22 _ _ fact754 («conditional_rule.closed-extension-finite» (X := (sp77)))
private theorem fact1644 : ¬(Countable (sp50)) :=
  propLogic22 _ _ fact755 («conditional_rule.closed-extension-countable» (X := (sp77)))
private theorem fact1645 : FirstCountableTopology (sp50) :=
  propLogic25 _ _ fact756 («conditional_rule.closed-extension-first-countable» (X := (sp77)))
private theorem fact1646 : ¬(SecondCountableTopology (sp50)) :=
  propLogic22 _ _ fact757 («conditional_rule.closed-extension-second-countable» (X := (sp77)))
private theorem fact1647 : BaireSpace (sp50) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp77)))
private theorem fact1648 : T0Space (sp50) :=
  propLogic25 _ _ fact759 («conditional_rule.closed-extension-t0» (X := (sp77)))
private theorem fact1649 : TopologyByExample.TDSpace (sp67) :=
  propLogic71 _ _ _ fact401 Shared02.fact516 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1650 : ¬(T1Space (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1101 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1651 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1091 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1652 : ¬(T2Space (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1103 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1653 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1082 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1654 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1090 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1655 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1097 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1656 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic68 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1657 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1084 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1658 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic68 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1659 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic68 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1660 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic68 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1661 : ¬(CompactSpace (sp67)) :=
  propLogic68 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1662 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic68 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1663 : ¬(PrespectralSpace (sp67)) :=
  propLogic68 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1664 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic71 _ _ _ fact750 Shared02.fact496 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1665 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic68 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1666 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1667 : ¬(Finite (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1085 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1668 : ¬(Countable (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1080 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1669 : FirstCountableTopology (sp67) :=
  propLogic71 _ _ _ fact439 Shared03.fact1087 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1670 : ¬(SecondCountableTopology (sp67)) :=
  propLogic69 _ _ _ Shared03.fact1095 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1671 : BaireSpace (sp67) :=
  propLogic71 _ _ _ fact1223 Shared03.fact1063 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1672 : T0Space (sp67) :=
  propLogic71 _ _ _ fact447 Shared03.fact1089 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1673 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic22 _ _ fact784 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1674 : ¬(T1Space (sp32)) :=
  have _h3575 : Nonempty (sp61) := condition882
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1675 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h3578 : Nonempty (sp61) := condition882
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1676 : ¬(T2Space (sp32)) :=
  have _h3581 : Nonempty (sp61) := condition882
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1677 : TopologyByExample.DSpace (sp32) :=
  propLogic25 _ _ fact788 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1678 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic22 _ _ fact789 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1679 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic22 _ _ fact790 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1680 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic21 _ _ fact791 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1681 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic28 _ _ _ fact792 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1682 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic22 _ _ fact793 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1683 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic22 _ _ fact794 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1684 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic22 _ _ fact795 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1685 : ¬(CompactSpace (sp32)) :=
  propLogic22 _ _ fact796 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1686 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic22 _ _ fact797 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1687 : ¬(PrespectralSpace (sp32)) :=
  propLogic22 _ _ fact798 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1688 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic25 _ _ fact799 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1689 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic22 _ _ fact800 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1690 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h3610 : Nonempty (sp61) := condition882
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1691 : ¬(Finite (sp32)) :=
  propLogic22 _ _ fact802 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1692 : ¬(Countable (sp32)) :=
  propLogic22 _ _ fact803 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1693 : FirstCountableTopology (sp32) :=
  propLogic25 _ _ fact804 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1694 : ¬(SecondCountableTopology (sp32)) :=
  propLogic22 _ _ fact805 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1695 : BaireSpace (sp32) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1696 : T0Space (sp32) :=
  propLogic25 _ _ fact807 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1697 : TopologyByExample.TDSpace (sp64) :=
  propLogic25 _ _ fact832 («conditional_rule.closed-extension-t-d» (X := (sp84)))
private theorem fact1698 : ¬(T1Space (sp64)) :=
  have _h3627 : Nonempty (sp84) := condition907
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp84)))
private theorem fact1699 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3630 : Nonempty (sp84) := condition907
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp84)))
private theorem fact1700 : ¬(T2Space (sp64)) :=
  have _h3633 : Nonempty (sp84) := condition907
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp84)))
private theorem fact1701 : TopologyByExample.DSpace (sp64) :=
  propLogic25 _ _ fact836 («conditional_rule.closed-extension-d-space» (X := (sp84)))
private theorem fact1702 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic22 _ _ fact837 («conditional_rule.closed-extension-well-filtered» (X := (sp84)))
private theorem fact1703 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic22 _ _ fact838 («conditional_rule.closed-extension-sober» (X := (sp84)))
private theorem fact1704 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic21 _ _ fact839 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp84)))
private theorem fact1705 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic28 _ _ _ fact840 («conditional_rule.closed-extension-scott» (X := (sp84)))
private theorem fact1706 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic22 _ _ fact841 («conditional_rule.closed-extension-b-space» (X := (sp84)))
private theorem fact1707 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic22 _ _ fact842 («conditional_rule.closed-extension-c-space» (X := (sp84)))
private theorem fact1708 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic22 _ _ fact843 («conditional_rule.closed-extension-core-compact» (X := (sp84)))
private theorem fact1709 : ¬(CompactSpace (sp64)) :=
  propLogic22 _ _ fact844 («conditional_rule.closed-extension-compact» (X := (sp84)))
private theorem fact1710 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic22 _ _ fact845 («conditional_rule.closed-extension-locally-compact» (X := (sp84)))
private theorem fact1711 : ¬(PrespectralSpace (sp64)) :=
  propLogic22 _ _ fact846 («conditional_rule.closed-extension-compact-open-basis» (X := (sp84)))
private theorem fact1712 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic25 _ _ fact847 («conditional_rule.closed-extension-coherent» (X := (sp84)))
private theorem fact1713 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic22 _ _ fact848 («conditional_rule.closed-extension-noetherian» (X := (sp84)))
private theorem fact1714 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3662 : Nonempty (sp84) := condition907
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp84)))
private theorem fact1715 : ¬(Finite (sp64)) :=
  propLogic22 _ _ fact850 («conditional_rule.closed-extension-finite» (X := (sp84)))
private theorem fact1716 : ¬(Countable (sp64)) :=
  propLogic22 _ _ fact851 («conditional_rule.closed-extension-countable» (X := (sp84)))
private theorem fact1717 : FirstCountableTopology (sp64) :=
  propLogic25 _ _ fact852 («conditional_rule.closed-extension-first-countable» (X := (sp84)))
private theorem fact1718 : ¬(SecondCountableTopology (sp64)) :=
  propLogic22 _ _ fact853 («conditional_rule.closed-extension-second-countable» (X := (sp84)))
private theorem fact1719 : BaireSpace (sp64) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp84)))
private theorem fact1720 : T0Space (sp64) :=
  propLogic25 _ _ fact855 («conditional_rule.closed-extension-t0» (X := (sp84)))
private theorem fact1721 : ¬(TopologyByExample.TDSpace (sp76)) :=
  propLogic31 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1722 : ¬(T1Space (sp76)) :=
  propLogic31 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1723 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic31 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1724 : ¬(T2Space (sp76)) :=
  propLogic31 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1725 : TopologyByExample.DSpace (sp76) :=
  propLogic70 _ _ _ fact477 Shared03.fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1726 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic70 _ _ _ fact1279 Shared03.fact1065 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1727 : TopologyByExample.SoberSpace (sp76) :=
  propLogic70 _ _ _ fact412 Shared03.fact1064 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1728 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic29 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1729 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic29 _ _ _ fact402 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1730 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic29 _ _ _ fact405 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1731 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic29 _ _ _ fact404 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1732 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic29 _ _ _ fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1733 : ¬(CompactSpace (sp76)) :=
  propLogic29 _ _ _ fact420 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1734 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic29 _ _ _ fact416 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1735 : ¬(PrespectralSpace (sp76)) :=
  propLogic29 _ _ _ fact427 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1736 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic70 _ _ _ fact750 Shared03.fact1521 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1737 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic29 _ _ _ fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1738 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic29 _ _ _ fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1739 : ¬(Finite (sp76)) :=
  propLogic29 _ _ _ fact433 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1740 : ¬(Countable (sp76)) :=
  propLogic29 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1741 : FirstCountableTopology (sp76) :=
  propLogic70 _ _ _ fact439 Shared03.fact434 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1742 : ¬(SecondCountableTopology (sp76)) :=
  propLogic29 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1743 : BaireSpace (sp76) :=
  propLogic70 _ _ _ fact1223 Shared00.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1744 : T0Space (sp76) :=
  propLogic70 _ _ _ fact447 Shared03.fact261 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1745 : TopologyByExample.TDSpace (sp79) :=
  propLogic8 _ _ fact401 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1746 : ¬(T1Space (sp79)) :=
  have _h3727 : Nonempty TopologyByExample.HalfDisc := condition486
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1747 : ¬(TopologyByExample.KCSpace (sp79)) :=
  have _h3730 : Nonempty TopologyByExample.HalfDisc := condition486
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1748 : ¬(T2Space (sp79)) :=
  have _h3733 : Nonempty TopologyByExample.HalfDisc := condition486
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1749 : TopologyByExample.DSpace (sp79) :=
  propLogic8 _ _ fact477 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1750 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic8 _ _ fact1279 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1751 : TopologyByExample.SoberSpace (sp79) :=
  propLogic8 _ _ fact412 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1752 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic14 _ _ fact396 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1753 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic134 _ _ _ fact402 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1754 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic5 _ _ fact405 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1755 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic5 _ _ fact404 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1756 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  propLogic5 _ _ fact417 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1757 : ¬(CompactSpace (sp79)) :=
  propLogic5 _ _ fact420 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1758 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic5 _ _ fact416 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1759 : ¬(PrespectralSpace (sp79)) :=
  propLogic5 _ _ fact427 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1760 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic8 _ _ fact750 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1761 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic5 _ _ fact430 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1762 : ¬(ZeroDimensionalSpace (sp79)) :=
  have _h3762 : Nonempty TopologyByExample.HalfDisc := condition486
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1763 : ¬(Finite (sp79)) :=
  propLogic5 _ _ fact433 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1764 : ¬(Countable (sp79)) :=
  propLogic5 _ _ fact437 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1765 : FirstCountableTopology (sp79) :=
  propLogic8 _ _ fact439 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1766 : ¬(SecondCountableTopology (sp79)) :=
  propLogic5 _ _ fact444 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1767 : BaireSpace (sp79) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1768 : T0Space (sp79) :=
  propLogic8 _ _ fact447 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1769 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic5 _ _ fact856 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1770 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic5 _ _ fact861 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1771 : ¬(T1Space (sp21)) :=
  propLogic9 _ _ fact1770 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp21)))
private theorem fact1772 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic5 _ _ fact862 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1773 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic2 _ _ fact1772 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1774 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1775 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  have _h3791 : Nonempty (sp77) := condition857
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp77)))
private theorem fact1776 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic14 _ _ fact1775 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1777 : ¬(T2Space (sp21)) :=
  propLogic3 _ _ _ fact1774 fact1776 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1778 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic5 _ _ fact863 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1779 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic14 _ _ fact864 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1780 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic134 _ _ _ fact865 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1781 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic5 _ _ fact866 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1782 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic5 _ _ fact867 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1783 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic5 _ _ fact868 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1784 : CompactSpace (sp21) :=
  propLogic8 _ _ fact869 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1785 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic5 _ _ fact870 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1786 : ¬(PrespectralSpace (sp21)) :=
  propLogic5 _ _ fact871 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1787 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic8 _ _ fact872 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1788 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic5 _ _ fact873 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1789 : LocallyPathConnectedSpace (sp21) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp53)))
private theorem fact1790 : LocallyConnectedSpace (sp21) :=
  propLogic1 _ _ fact1789 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp21)))
private theorem fact1791 : LindelofSpace (sp53) :=
  propLogic6 _ («conditional_rule.open-extension-lindelof» (X := (sp77)))
private theorem fact1792 : LindelofSpace (sp21) :=
  propLogic8 _ _ fact1791 («conditional_rule.closed-extension-lindelof» (X := (sp53)))
private theorem fact1793 : ¬(HereditarilyLindelofSpace (sp77)) :=
  propLogic29 _ _ _ fact1360 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1794 : ¬(HereditarilyLindelofSpace (sp53)) :=
  propLogic22 _ _ fact1793 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp77)))
private theorem fact1795 : ¬(HereditarilyLindelofSpace (sp21)) :=
  propLogic5 _ _ fact1794 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp53)))
private theorem fact1796 : ¬(PerfectlyNormalSpace (sp21)) :=
  propLogic11 _ _ _ fact1792 fact1795 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp21)))
private theorem fact1797 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic36 _ _ _ fact1790 fact1796 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp21)))
private theorem fact1798 : ¬(Finite (sp21)) :=
  propLogic5 _ _ fact875 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1799 : ¬(Countable (sp21)) :=
  propLogic5 _ _ fact876 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1800 : FirstCountableTopology (sp21) :=
  propLogic8 _ _ fact877 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1801 : ¬(SecondCountableTopology (sp21)) :=
  propLogic5 _ _ fact878 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1802 : BaireSpace (sp21) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1803 : T0Space (sp21) :=
  propLogic8 _ _ fact880 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1804 : TopologyByExample.TDSpace (sp37) :=
  propLogic25 _ _ fact1649 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1805 : Nonempty (sp67) := by
  have h3851 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h3851
  have h3850 : Nonempty (sp67) := inferInstance
  exact h3850
private theorem fact1806 : ¬(T1Space (sp37)) :=
  have _h3852 : Nonempty (sp67) := condition1805
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact1807 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3855 : Nonempty (sp67) := condition1805
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact1808 : ¬(T2Space (sp37)) :=
  have _h3858 : Nonempty (sp67) := condition1805
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact1809 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic22 _ _ fact1653 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact1810 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic22 _ _ fact1654 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact1811 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic22 _ _ fact1655 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact1812 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic22 _ _ fact1656 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact1813 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic22 _ _ fact1657 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact1814 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic22 _ _ fact1658 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact1815 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic22 _ _ fact1659 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact1816 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic22 _ _ fact1660 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact1817 : CompactSpace (sp37) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact1818 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic22 _ _ fact1662 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact1819 : ¬(PrespectralSpace (sp37)) :=
  propLogic22 _ _ fact1663 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact1820 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic25 _ _ fact1664 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact1821 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic22 _ _ fact1665 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact1822 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3887 : Nonempty (sp67) := condition1805
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1823 : ¬(Finite (sp37)) :=
  propLogic22 _ _ fact1667 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact1824 : ¬(Countable (sp37)) :=
  propLogic22 _ _ fact1668 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact1825 : FirstCountableTopology (sp37) :=
  propLogic25 _ _ fact1669 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact1826 : ¬(SecondCountableTopology (sp37)) :=
  propLogic22 _ _ fact1670 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact1827 : BaireSpace (sp37) :=
  propLogic25 _ _ fact1671 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact1828 : T0Space (sp37) :=
  propLogic25 _ _ fact1672 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact1829 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic5 _ _ fact881 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1830 : ¬(T1Space (sp11)) :=
  propLogic9 _ _ fact1829 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1831 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic5 _ _ fact887 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1832 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic2 _ _ fact1831 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact1833 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1834 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h3914 : Nonempty (sp61) := condition882
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact1835 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic14 _ _ fact1834 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1836 : ¬(T2Space (sp11)) :=
  propLogic3 _ _ _ fact1833 fact1835 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1837 : TopologyByExample.DSpace (sp11) :=
  propLogic8 _ _ fact886 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1838 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic5 _ _ fact888 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1839 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic14 _ _ fact889 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1840 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic134 _ _ _ fact890 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1841 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic5 _ _ fact891 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1842 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic5 _ _ fact892 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1843 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic5 _ _ fact893 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1844 : CompactSpace (sp11) :=
  propLogic8 _ _ fact894 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1845 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic5 _ _ fact895 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1846 : ¬(PrespectralSpace (sp11)) :=
  propLogic5 _ _ fact896 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1847 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic8 _ _ fact897 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1848 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic5 _ _ fact898 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1849 : LocallyPathConnectedSpace (sp11) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1850 : LocallyConnectedSpace (sp11) :=
  propLogic1 _ _ fact1849 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1851 : LindelofSpace (sp35) :=
  propLogic6 _ («conditional_rule.open-extension-lindelof» (X := (sp61)))
private theorem fact1852 : LindelofSpace (sp11) :=
  propLogic8 _ _ fact1851 («conditional_rule.closed-extension-lindelof» (X := (sp35)))
private theorem fact1853 : ¬(HereditarilyLindelofSpace (sp61)) :=
  propLogic20 _ _ _ fact1360 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1854 : ¬(HereditarilyLindelofSpace (sp35)) :=
  propLogic22 _ _ fact1853 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp61)))
private theorem fact1855 : ¬(HereditarilyLindelofSpace (sp11)) :=
  propLogic5 _ _ fact1854 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp35)))
private theorem fact1856 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic11 _ _ _ fact1852 fact1855 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp11)))
private theorem fact1857 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic36 _ _ _ fact1850 fact1856 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact1858 : ¬(Finite (sp11)) :=
  propLogic5 _ _ fact900 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1859 : ¬(Countable (sp11)) :=
  propLogic5 _ _ fact901 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1860 : FirstCountableTopology (sp11) :=
  propLogic8 _ _ fact902 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1861 : ¬(SecondCountableTopology (sp11)) :=
  propLogic5 _ _ fact903 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1862 : BaireSpace (sp11) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1863 : T0Space (sp11) :=
  propLogic8 _ _ fact905 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1864 : TopologyByExample.TDSpace (sp36) :=
  propLogic8 _ _ fact906 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1865 : FirstCountableTopology (sp36) :=
  propLogic8 _ _ fact927 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1866 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic8 _ _ fact922 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1867 : BaireSpace (sp36) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1868 : TopologyByExample.PathPreconnectedSpace (sp36) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (sp66)))
private theorem fact1869 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp66)) :=
  have _h3986 : Nonempty (sp84) := condition907
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp84)))
private theorem fact1870 : ¬(TopologyByExample.ArcConnectedSpace (sp36)) :=
  propLogic14 _ _ fact1869 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp66)))
private theorem fact1871 : ¬(T2Space (sp36)) :=
  propLogic3 _ _ _ fact1868 fact1870 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp36)))
private theorem fact1872 : ¬(T1Space (sp36)) :=
  propLogic162 _ _ _ _ _ fact1865 fact1866 fact1867 fact1871 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (sp36)))
private theorem fact1873 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic5 _ _ fact912 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1874 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic2 _ _ fact1873 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp36)))
private theorem fact1875 : TopologyByExample.DSpace (sp36) :=
  propLogic8 _ _ fact911 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1876 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic5 _ _ fact913 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1877 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic14 _ _ fact914 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1878 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic134 _ _ _ fact915 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1879 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic5 _ _ fact916 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1880 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic5 _ _ fact917 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1881 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic5 _ _ fact918 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1882 : CompactSpace (sp36) :=
  propLogic8 _ _ fact919 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1883 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic5 _ _ fact920 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1884 : ¬(PrespectralSpace (sp36)) :=
  propLogic5 _ _ fact921 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1885 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic5 _ _ fact923 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1886 : LocallyPathConnectedSpace (sp36) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp66)))
private theorem fact1887 : LocallyConnectedSpace (sp36) :=
  propLogic1 _ _ fact1886 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp36)))
private theorem fact1888 : LindelofSpace (sp66) :=
  propLogic6 _ («conditional_rule.open-extension-lindelof» (X := (sp84)))
private theorem fact1889 : LindelofSpace (sp36) :=
  propLogic8 _ _ fact1888 («conditional_rule.closed-extension-lindelof» (X := (sp66)))
private theorem fact1890 : ¬(HereditarilyLindelofSpace (sp84)) :=
  propLogic68 _ _ _ fact1360 («conditional_rule.sum-hereditarily-lindelof» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1891 : ¬(HereditarilyLindelofSpace (sp66)) :=
  propLogic22 _ _ fact1890 («conditional_rule.open-extension-hereditarily-lindelof» (X := (sp84)))
private theorem fact1892 : ¬(HereditarilyLindelofSpace (sp36)) :=
  propLogic5 _ _ fact1891 («conditional_rule.closed-extension-hereditarily-lindelof» (X := (sp66)))
private theorem fact1893 : ¬(PerfectlyNormalSpace (sp36)) :=
  propLogic11 _ _ _ fact1889 fact1892 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp36)))
private theorem fact1894 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic36 _ _ _ fact1887 fact1893 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp36)))
private theorem fact1895 : ¬(Finite (sp36)) :=
  propLogic5 _ _ fact925 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1896 : ¬(Countable (sp36)) :=
  propLogic5 _ _ fact926 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1897 : ¬(SecondCountableTopology (sp36)) :=
  propLogic5 _ _ fact928 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1898 : T0Space (sp36) :=
  propLogic8 _ _ fact930 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1899 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic22 _ _ fact1721 («conditional_rule.open-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1900 : Nonempty (sp76) := by
  have h4047 : Nonempty TopologyByExample.HalfDisc := condition486
  let : Nonempty TopologyByExample.HalfDisc := h4047
  have h4046 : Nonempty (sp76) := inferInstance
  exact h4046
private theorem fact1901 : ¬(T1Space (sp51)) :=
  have _h4048 : Nonempty (sp76) := condition1900
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact1902 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h4051 : Nonempty (sp76) := condition1900
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact1903 : ¬(T2Space (sp51)) :=
  have _h4054 : Nonempty (sp76) := condition1900
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact1904 : TopologyByExample.DSpace (sp51) :=
  propLogic25 _ _ fact1725 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact1905 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic25 _ _ fact1726 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact1906 : TopologyByExample.SoberSpace (sp51) :=
  propLogic25 _ _ fact1727 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact1907 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic22 _ _ fact1728 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact1908 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic22 _ _ fact1729 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact1909 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic22 _ _ fact1730 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact1910 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic22 _ _ fact1731 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact1911 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic22 _ _ fact1732 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact1912 : CompactSpace (sp51) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact1913 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic22 _ _ fact1734 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact1914 : ¬(PrespectralSpace (sp51)) :=
  propLogic22 _ _ fact1735 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact1915 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic25 _ _ fact1736 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact1916 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic22 _ _ fact1737 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact1917 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h4083 : Nonempty (sp76) := condition1900
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact1918 : ¬(Finite (sp51)) :=
  propLogic22 _ _ fact1739 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact1919 : ¬(Countable (sp51)) :=
  propLogic22 _ _ fact1740 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact1920 : FirstCountableTopology (sp51) :=
  propLogic25 _ _ fact1741 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact1921 : ¬(SecondCountableTopology (sp51)) :=
  propLogic22 _ _ fact1742 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact1922 : BaireSpace (sp51) :=
  propLogic25 _ _ fact1743 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact1923 : T0Space (sp51) :=
  propLogic25 _ _ fact1744 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact1924 : TopologyByExample.TDSpace (sp81) :=
  propLogic25 _ _ fact401 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1925 : ¬(T1Space (sp81)) :=
  have _h4100 : Nonempty TopologyByExample.HalfDisc := condition486
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1926 : ¬(TopologyByExample.KCSpace (sp81)) :=
  have _h4103 : Nonempty TopologyByExample.HalfDisc := condition486
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1927 : ¬(T2Space (sp81)) :=
  have _h4106 : Nonempty TopologyByExample.HalfDisc := condition486
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1928 : TopologyByExample.DSpace (sp81) :=
  propLogic25 _ _ fact477 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1929 : TopologyByExample.WellFilteredSpace (sp81) :=
  propLogic25 _ _ fact1279 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1930 : TopologyByExample.SoberSpace (sp81) :=
  propLogic25 _ _ fact412 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1931 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic22 _ _ fact396 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1932 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic22 _ _ fact402 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1933 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic22 _ _ fact405 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1934 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic22 _ _ fact404 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1935 : ¬(TopologyByExample.CoreCompactSpace (sp81)) :=
  propLogic22 _ _ fact417 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1936 : CompactSpace (sp81) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1937 : ¬(LocallyCompactSpace (sp81)) :=
  propLogic22 _ _ fact416 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1938 : ¬(PrespectralSpace (sp81)) :=
  propLogic22 _ _ fact427 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1939 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic25 _ _ fact750 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1940 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic22 _ _ fact430 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1941 : ¬(ZeroDimensionalSpace (sp81)) :=
  have _h4135 : Nonempty TopologyByExample.HalfDisc := condition486
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1942 : ¬(Finite (sp81)) :=
  propLogic22 _ _ fact433 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1943 : ¬(Countable (sp81)) :=
  propLogic22 _ _ fact437 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1944 : FirstCountableTopology (sp81) :=
  propLogic25 _ _ fact439 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1945 : ¬(SecondCountableTopology (sp81)) :=
  propLogic22 _ _ fact444 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1946 : BaireSpace (sp81) :=
  propLogic25 _ _ fact1223 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1947 : T0Space (sp81) :=
  propLogic25 _ _ fact447 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1948 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic22 _ _ fact931 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1949 : Nonempty (sp58) := by
  have h4153 : Nonempty TopologyByExample.Helly.Space := condition678
  let : Nonempty TopologyByExample.Helly.Space := h4153
  have h4152 : Nonempty (sp58) := inferInstance
  exact h4152
private theorem fact1950 : ¬(T1Space (sp30)) :=
  have _h4154 : Nonempty (sp58) := condition1949
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1951 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h4157 : Nonempty (sp58) := condition1949
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1952 : ¬(T2Space (sp30)) :=
  have _h4160 : Nonempty (sp58) := condition1949
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1953 : TopologyByExample.DSpace (sp30) :=
  propLogic25 _ _ fact935 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1954 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic22 _ _ fact936 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1955 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic22 _ _ fact937 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1956 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic21 _ _ fact938 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1957 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic28 _ _ _ fact939 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1958 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic22 _ _ fact940 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1959 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic22 _ _ fact941 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1960 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic25 _ _ fact942 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1961 : CompactSpace (sp30) :=
  propLogic25 _ _ fact943 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1962 : LocallyCompactSpace (sp30) :=
  propLogic25 _ _ fact944 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1963 : ¬(PrespectralSpace (sp30)) :=
  propLogic22 _ _ fact945 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1964 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic25 _ _ fact947 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1965 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic22 _ _ fact948 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1966 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h4189 : Nonempty (sp58) := condition1949
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1967 : ¬(Finite (sp30)) :=
  propLogic22 _ _ fact950 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1968 : ¬(Countable (sp30)) :=
  propLogic22 _ _ fact951 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1969 : FirstCountableTopology (sp30) :=
  propLogic25 _ _ fact952 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1970 : ¬(SecondCountableTopology (sp30)) :=
  propLogic22 _ _ fact953 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1971 : BaireSpace (sp30) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1972 : T0Space (sp30) :=
  propLogic25 _ _ fact955 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1973 : TopologyByExample.TDSpace (sp62) :=
  propLogic25 _ _ fact956 («conditional_rule.closed-extension-t-d» (X := (sp83)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1974 : Nonempty (sp83) := by
  have h4207 : Nonempty TopologyByExample.Helly.Space := condition678
  let : Nonempty TopologyByExample.Helly.Space := h4207
  have h4206 : Nonempty (sp83) := inferInstance
  exact h4206
private theorem fact1975 : ¬(T1Space (sp62)) :=
  have _h4208 : Nonempty (sp83) := condition1974
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp83)))
private theorem fact1976 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h4211 : Nonempty (sp83) := condition1974
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp83)))
private theorem fact1977 : ¬(T2Space (sp62)) :=
  have _h4214 : Nonempty (sp83) := condition1974
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp83)))
private theorem fact1978 : TopologyByExample.DSpace (sp62) :=
  propLogic25 _ _ fact960 («conditional_rule.closed-extension-d-space» (X := (sp83)))
private theorem fact1979 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic22 _ _ fact961 («conditional_rule.closed-extension-well-filtered» (X := (sp83)))
private theorem fact1980 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic22 _ _ fact962 («conditional_rule.closed-extension-sober» (X := (sp83)))
private theorem fact1981 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic21 _ _ fact963 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp83)))
private theorem fact1982 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic28 _ _ _ fact964 («conditional_rule.closed-extension-scott» (X := (sp83)))
private theorem fact1983 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic22 _ _ fact965 («conditional_rule.closed-extension-b-space» (X := (sp83)))
private theorem fact1984 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic22 _ _ fact966 («conditional_rule.closed-extension-c-space» (X := (sp83)))
private theorem fact1985 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic25 _ _ fact967 («conditional_rule.closed-extension-core-compact» (X := (sp83)))
private theorem fact1986 : CompactSpace (sp62) :=
  propLogic25 _ _ fact968 («conditional_rule.closed-extension-compact» (X := (sp83)))
private theorem fact1987 : LocallyCompactSpace (sp62) :=
  propLogic25 _ _ fact969 («conditional_rule.closed-extension-locally-compact» (X := (sp83)))
private theorem fact1988 : ¬(PrespectralSpace (sp62)) :=
  propLogic22 _ _ fact970 («conditional_rule.closed-extension-compact-open-basis» (X := (sp83)))
private theorem fact1989 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic25 _ _ fact971 («conditional_rule.closed-extension-coherent» (X := (sp83)))
private theorem fact1990 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic22 _ _ fact972 («conditional_rule.closed-extension-noetherian» (X := (sp83)))
private theorem fact1991 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h4243 : Nonempty (sp83) := condition1974
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp83)))
private theorem fact1992 : ¬(Finite (sp62)) :=
  propLogic22 _ _ fact974 («conditional_rule.closed-extension-finite» (X := (sp83)))
private theorem fact1993 : ¬(Countable (sp62)) :=
  propLogic22 _ _ fact975 («conditional_rule.closed-extension-countable» (X := (sp83)))
private theorem fact1994 : FirstCountableTopology (sp62) :=
  propLogic25 _ _ fact976 («conditional_rule.closed-extension-first-countable» (X := (sp83)))
private theorem fact1995 : ¬(SecondCountableTopology (sp62)) :=
  propLogic22 _ _ fact977 («conditional_rule.closed-extension-second-countable» (X := (sp83)))
private theorem fact1996 : BaireSpace (sp62) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp83)))
private theorem fact1997 : T0Space (sp62) :=
  propLogic25 _ _ fact979 («conditional_rule.closed-extension-t0» (X := (sp83)))
private theorem fact1998 : ¬(TopologyByExample.TDSpace (sp75)) :=
  propLogic31 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1999 : ¬(T1Space (sp75)) :=
  propLogic31 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2000 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic31 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2001 : ¬(T2Space (sp75)) :=
  propLogic31 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2002 : TopologyByExample.DSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact832 Shared03.fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2003 : TopologyByExample.WellFilteredSpace (sp75) :=
  propLogic70 _ _ _ fact1589 Shared03.fact1065 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2004 : TopologyByExample.SoberSpace (sp75) :=
  propLogic70 _ _ _ fact1591 Shared03.fact1064 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2005 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic29 _ _ _ Shared02.fact815 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2006 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact838 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2007 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact818 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2008 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact817 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2009 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact831 Shared03.fact213 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2010 : CompactSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact819 Shared03.fact200 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2011 : LocallyCompactSpace (sp75) :=
  propLogic70 _ _ _ Shared02.fact830 Shared03.fact212 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2012 : ¬(PrespectralSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact827 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2013 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic70 _ _ _ fact946 Shared03.fact1521 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2014 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact837 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2015 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic29 _ _ _ Shared02.fact826 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2016 : ¬(Finite (sp75)) :=
  propLogic29 _ _ _ Shared02.fact834 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2017 : ¬(Countable (sp75)) :=
  propLogic29 _ _ _ Shared02.fact813 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2018 : FirstCountableTopology (sp75) :=
  propLogic70 _ _ _ Shared02.fact835 Shared03.fact434 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2019 : ¬(SecondCountableTopology (sp75)) :=
  propLogic29 _ _ _ Shared02.fact833 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2020 : BaireSpace (sp75) :=
  propLogic70 _ _ _ fact1609 Shared00.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2021 : T0Space (sp75) :=
  propLogic70 _ _ _ Shared02.fact839 Shared03.fact261 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2022 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact633 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2023 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h4308 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h4308
private theorem fact2024 : ¬(T1Space (sp74)) :=
  have _h4309 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2023
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2025 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h4312 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2023
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2026 : ¬(T2Space (sp74)) :=
  have _h4315 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2023
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2027 : ¬(TopologyByExample.DSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact626 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2028 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact635 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2029 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact632 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2030 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic14 _ _ Shared01.fact618 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2031 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic134 _ _ _ Shared01.fact631 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2032 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact620 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2033 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact619 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2034 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic8 _ _ Shared01.fact624 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2035 : ¬(CompactSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact622 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2036 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact617 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2037 : ¬(PrespectralSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact623 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2038 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic8 _ _ Shared01.fact621 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2039 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic5 _ _ Shared01.fact630 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2040 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h4344 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2023
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2041 : ¬(Finite (sp74)) :=
  propLogic5 _ _ Shared01.fact627 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2042 : ¬(Countable (sp74)) :=
  propLogic5 _ _ Shared01.fact625 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2043 : FirstCountableTopology (sp74) :=
  propLogic8 _ _ Shared01.fact629 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2044 : SecondCountableTopology (sp74) :=
  propLogic8 _ _ Shared01.fact628 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2045 : BaireSpace (sp74) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2046 : T0Space (sp74) :=
  propLogic8 _ _ Shared01.fact634 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2047 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic5 _ _ Shared01.fact765 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2048 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic5 _ _ Shared01.fact757 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2049 : ¬(T1Space (sp41)) :=
  propLogic9 _ _ fact2048 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp41)))
private theorem fact2050 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic5 _ _ Shared01.fact767 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2051 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic2 _ _ fact2050 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp41)))
private theorem fact2052 : TopologyByExample.PathPreconnectedSpace (sp41) :=
  propLogic6 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2053 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  have _h4373 : Nonempty TopologyByExample.HofmannLawsonSpace := condition2023
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2054 : ¬(TopologyByExample.ArcConnectedSpace (sp41)) :=
  propLogic14 _ _ fact2053 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2055 : ¬(T2Space (sp41)) :=
  propLogic3 _ _ _ fact2052 fact2054 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp41)))
private theorem fact2056 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic5 _ _ Shared01.fact764 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2057 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic14 _ _ Shared01.fact749 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2058 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic134 _ _ _ Shared01.fact762 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2059 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic5 _ _ Shared01.fact750 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2060 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic5 _ _ Shared01.fact751 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2061 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic8 _ _ Shared01.fact755 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2062 : CompactSpace (sp41) :=
  propLogic8 _ _ Shared01.fact753 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2063 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic5 _ _ Shared01.fact760 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2064 : ¬(PrespectralSpace (sp41)) :=
  propLogic5 _ _ Shared01.fact754 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2065 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic8 _ _ Shared01.fact752 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2066 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic5 _ _ Shared01.fact761 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2067 : PreconnectedSpace (sp41) :=
  propLogic1 _ _ fact2052 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp41)))
private theorem fact2068 : ¬(IndiscreteTopology (sp41)) :=
  propLogic2 _ _ fact2066 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp41)))
private theorem fact2069 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic36 _ _ _ fact2067 fact2068 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp41)))
private theorem fact2070 : ¬(Finite (sp41)) :=
  propLogic5 _ _ Shared01.fact758 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2071 : ¬(Countable (sp41)) :=
  propLogic5 _ _ Shared01.fact756 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2072 : FirstCountableTopology (sp41) :=
  propLogic8 _ _ Shared01.fact759 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2073 : SecondCountableTopology (sp41) :=
  propLogic8 _ _ Shared01.fact763 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2074 : BaireSpace (sp41) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2075 : T0Space (sp41) :=
  propLogic8 _ _ Shared01.fact766 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2076 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h4420 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h4421 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4420
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h4421
  have h4419 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4420
    let h_nonempty := h4421
    exact (inferInstance))
  exact h4419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2077 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h4423 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h4423
private theorem fact2078 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4422 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2076
  have _h4424 : Nonempty TopologyByExample.TwoLimitSequence := condition2077
  propLogic29 _ _ _ Shared03.fact168 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2079 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h4427 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2076
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h4427
  have h4428 : Nonempty TopologyByExample.TwoLimitSequence := condition2077
  let : Nonempty TopologyByExample.TwoLimitSequence := h4428
  have h4426 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h4426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2080 : Nonempty TopologyByExample.Gao.Space := by
  have h4430 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h4430
private theorem fact2081 : ¬(TopologyByExample.TDSpace (sp39)) :=
  have _h4429 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4431 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic29 _ _ _ fact2078 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2082 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact2083 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact2084 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic9 _ _ fact2083 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2085 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic36 _ _ _ fact2082 fact2084 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2086 : ¬(T1Space (sp39)) :=
  have _h4438 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4439 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic31 _ _ _ fact2085 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2087 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact2088 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact2089 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h4445 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic2 _ _ fact2088 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact2090 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact2087 fact2089 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact2091 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact2090 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact2092 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h4449 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4450 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic120 _ _ _ fact2091 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2093 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact2082 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2094 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic11 _ _ _ fact2093 fact2084 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2095 : ¬(T2Space (sp39)) :=
  have _h4457 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4458 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic31 _ _ _ fact2094 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2096 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4462 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2076
  have _h4463 : Nonempty TopologyByExample.TwoLimitSequence := condition2077
  propLogic29 _ _ _ Shared03.fact151 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2097 : ¬(TopologyByExample.DSpace (sp39)) :=
  have _h4465 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4466 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic29 _ _ _ fact2096 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2098 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  have _h4469 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4470 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic67 _ _ _ _ _ fact2090 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2099 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact2100 : ¬(ContractibleSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_contractibleSpace
private theorem fact2101 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  have _h4474 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic3 _ _ _ fact2099 fact2100 (fun _ _ ↦ «conditional_rule.sober-hyperconnected-nonempty-implies-contractible» (X := (TopologyByExample.Gao.Space)))
private theorem fact2102 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  have _h4476 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4477 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic31 _ _ _ fact2101 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2103 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact2104 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact2103 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact2105 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h4482 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4483 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic31 _ _ _ fact2104 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2106 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4487 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2076
  have _h4488 : Nonempty TopologyByExample.TwoLimitSequence := condition2077
  propLogic67 _ _ _ _ _ Shared02.fact278 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2107 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h4490 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4491 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic32 _ _ _ _ _ fact2106 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2108 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4495 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2076
  have _h4496 : Nonempty TopologyByExample.TwoLimitSequence := condition2077
  propLogic29 _ _ _ Shared03.fact130 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2109 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h4498 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4499 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic29 _ _ _ fact2108 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2110 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4503 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2076
  have _h4504 : Nonempty TopologyByExample.TwoLimitSequence := condition2077
  propLogic31 _ _ _ Shared02.fact232 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2111 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h4506 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4507 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic29 _ _ _ fact2110 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2112 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact141 Shared03.fact1303 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2113 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact2087 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2114 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic13 _ _ _ fact2112 fact2113 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2115 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact2116 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  have _h4517 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic4 _ _ _ fact2115 fact2100 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.Gao.Space)))
private theorem fact2117 : ¬(CompactSpace (sp39)) :=
  have _h4519 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4520 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic31 _ _ _ fact2116 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2118 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact140 Shared03.fact1302 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2119 : LocallyCompactSpace (sp39) :=
  propLogic13 _ _ _ fact2118 fact2087 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2120 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4528 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2076
  have _h4529 : Nonempty TopologyByExample.TwoLimitSequence := condition2077
  propLogic29 _ _ _ Shared03.fact129 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2121 : ¬(PrespectralSpace (sp39)) :=
  have _h4531 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4532 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic29 _ _ _ fact2120 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2122 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4536 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2076
  have _h4537 : Nonempty TopologyByExample.TwoLimitSequence := condition2077
  propLogic66 _ _ _ _ _ Shared03.fact1296 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2123 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h4539 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4540 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic87 _ _ _ _ _ fact2122 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2124 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic9 _ _ fact2116 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2125 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h4545 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4546 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic31 _ _ _ fact2124 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2126 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact2099 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact2127 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic36 _ _ _ fact2126 fact2103 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact2128 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h4553 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4554 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic31 _ _ _ fact2127 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2129 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_anticompactSpace
private theorem fact2130 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic9 _ _ fact2129 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2131 : ¬(Finite (sp39)) :=
  have _h4559 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4560 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic31 _ _ _ fact2130 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2132 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact143 Shared03.fact1307 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2133 : Countable (sp39) :=
  propLogic13 _ _ _ fact2132 fact2082 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2134 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact157 Shared03.fact1748 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2135 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact2136 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact2135 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact2137 : FirstCountableTopology (sp39) :=
  propLogic13 _ _ _ fact2134 fact2136 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2138 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact156 Shared03.fact1305 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2139 : SecondCountableTopology (sp39) :=
  propLogic13 _ _ _ fact2138 fact2135 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2140 : ¬(BaireSpace (sp39)) :=
  have _h4577 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2079
  have _h4578 : Nonempty TopologyByExample.Gao.Space := condition2080
  propLogic73 _ _ _ _ _ _ _ fact2089 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2141 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic13 _ _ _ Shared03.fact147 Shared03.fact1324 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2142 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact2143 : T0Space (sp39) :=
  propLogic13 _ _ _ fact2141 fact2142 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2144 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic29 _ _ _ fact2081 («conditional_rule.sum-t-d» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2145 : ¬(T1Space (sp13)) :=
  propLogic29 _ _ _ fact2086 («conditional_rule.sum-t1» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2146 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact547 («conditional_rule.sum-kc-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2147 : ¬(T2Space (sp13)) :=
  propLogic31 _ _ _ Shared02.fact553 («conditional_rule.sum-t2» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2148 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic29 _ _ _ fact2097 («conditional_rule.sum-d-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2149 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ _ Shared03.fact830 («conditional_rule.sum-well-filtered» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2150 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ _ Shared03.fact626 («conditional_rule.sum-sober» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2151 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic31 _ _ _ Shared02.fact522 («conditional_rule.sum-alexandrov» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2152 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact549 («conditional_rule.sum-scott» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2153 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact524 («conditional_rule.sum-b-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2154 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact523 («conditional_rule.sum-c-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2155 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic70 _ _ _ fact2114 Shared03.fact591 («conditional_rule.sum-core-compact» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2156 : ¬(CompactSpace (sp13)) :=
  propLogic31 _ _ _ Shared03.fact615 («conditional_rule.sum-compact» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2157 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic31 _ _ _ Shared03.fact579 («conditional_rule.sum-locally-compact» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2158 : ¬(PrespectralSpace (sp13)) :=
  propLogic31 _ _ _ Shared03.fact583 («conditional_rule.sum-compact-open-basis» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2159 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic31 _ _ _ Shared03.fact594 («conditional_rule.sum-coherent» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2160 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact548 («conditional_rule.sum-noetherian» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2161 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact555 («conditional_rule.sum-zero-dimensional» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2162 : ¬(Finite (sp13)) :=
  propLogic31 _ _ _ Shared03.fact616 («conditional_rule.sum-finite» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2163 : Countable (sp13) :=
  propLogic70 _ _ _ fact2133 Shared03.fact609 («conditional_rule.sum-countable» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2164 : FirstCountableTopology (sp13) :=
  propLogic70 _ _ _ fact2137 Shared03.fact590 («conditional_rule.sum-first-countable» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2165 : SecondCountableTopology (sp13) :=
  propLogic70 _ _ _ fact2139 Shared03.fact589 («conditional_rule.sum-second-countable» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2166 : ¬(BaireSpace (sp13)) :=
  propLogic31 _ _ _ Shared02.fact533 («conditional_rule.sum-baire» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2167 : T0Space (sp13) :=
  propLogic70 _ _ _ fact2143 Shared03.fact630 («conditional_rule.sum-t0» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2168 : T1Space (sp16) :=
  propLogic25 _ _ fact274 («conditional_rule.alexandroff-duplicate-t1» (X := (sp49)))
private theorem fact2169 : TopologyByExample.TDSpace (sp16) :=
  propLogic1 _ _ fact2168 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp16)))
private theorem fact2170 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic22 _ _ fact275 («conditional_rule.alexandroff-duplicate-kc-space» (X := (sp49)))
private theorem fact2171 : ¬(T2Space (sp16)) :=
  propLogic22 _ _ fact276 («conditional_rule.alexandroff-duplicate-t2» (X := (sp49)))
private theorem fact2172 : TopologyByExample.DSpace (sp16) :=
  propLogic1 _ _ fact2168 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact2173 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic25 _ _ fact278 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (sp49)))
private theorem fact2174 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic21 _ _ fact279 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (sp49)))
private theorem fact2175 : ¬(FirstCountableTopology (sp16)) :=
  propLogic142 _ _ _ fact293 («conditional_rule.alexandroff-duplicate-first-countable» (X := (sp49)))
private theorem fact2176 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic2 _ _ fact2175 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp16)))
private theorem fact2177 : Countable (sp16) :=
  propLogic25 _ _ fact292 («conditional_rule.alexandroff-duplicate-countable» (X := (sp49)))
private theorem fact2178 : ¬(SequentialSpace (sp49)) :=
  propLogic31 _ _ _ Shared03.fact873 («conditional_rule.sum-sequential» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact2179 : ¬(SequentialSpace (sp16)) :=
  propLogic22 _ _ fact2178 («conditional_rule.alexandroff-duplicate-sequential» (X := (sp49)))
private theorem fact2180 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic26 _ _ _ fact2177 fact2179 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (sp16)))
private theorem fact2181 : ¬(PrespectralSpace (sp16)) :=
  propLogic22 _ _ fact287 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (sp49)))
private theorem fact2182 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic2 _ _ fact2181 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp16)))
private theorem fact2183 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic22 _ _ fact286 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (sp49)))
private theorem fact2184 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic2 _ _ fact2183 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp16)))
private theorem fact2185 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic22 _ _ fact284 («conditional_rule.alexandroff-duplicate-core-compact» (X := (sp49)))
private theorem fact2186 : ¬(CompactSpace (sp16)) :=
  propLogic22 _ _ fact285 («conditional_rule.alexandroff-duplicate-compact» (X := (sp49)))
private theorem fact2187 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic21 _ _ fact288 («conditional_rule.alexandroff-duplicate-coherent» (X := (sp49)))
private theorem fact2188 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic9 _ _ fact2186 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp16)))
private theorem fact2189 : ¬(CompletelyRegularSpace (sp49)) :=
  propLogic31 _ _ _ Shared01.fact597 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact2190 : ¬(CompletelyRegularSpace (sp16)) :=
  propLogic22 _ _ fact2189 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (sp49)))
private theorem fact2191 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic9 _ _ fact2190 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp16)))
private theorem fact2192 : ¬(Finite (sp16)) :=
  propLogic22 _ _ fact291 («conditional_rule.alexandroff-duplicate-finite» (X := (sp49)))
private theorem fact2193 : ¬(SecondCountableTopology (sp16)) :=
  propLogic9 _ _ fact2175 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp16)))
private theorem fact2194 : BaireSpace (sp16) :=
  propLogic6 _ («conditional_rule.alexandroff-duplicate-baire» (X := (sp49)))
private theorem fact2195 : T0Space (sp16) :=
  propLogic25 _ _ fact296 («conditional_rule.alexandroff-duplicate-t0» (X := (sp49)))
private theorem fact2196 : TopologyByExample.ScottTopologySpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2197 : ¬(FirstCountableTopology TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_firstCountableTopology
private theorem fact2198 : ¬(AlexandrovDiscrete TopologyByExample.HeDcpo) :=
  propLogic2 _ _ fact2197 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2199 : ¬(TopologyByExample.TDSpace TopologyByExample.HeDcpo) :=
  propLogic3 _ _ _ fact2196 fact2198 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HeDcpo)))
private theorem fact2200 : ¬(T1Space TopologyByExample.HeDcpo) :=
  propLogic9 _ _ fact2199 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HeDcpo)))
private theorem fact2201 : ¬(TopologyByExample.CoherentSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_coherentSpace
private theorem fact2202 : ¬(TopologyByExample.KCSpace TopologyByExample.HeDcpo) :=
  propLogic9 _ _ fact2201 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HeDcpo)))
private theorem fact2203 : ¬(TopologyByExample.SoberSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_soberSpace
private theorem fact2204 : ¬(T2Space TopologyByExample.HeDcpo) :=
  propLogic9 _ _ fact2203 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2205 : TopologyByExample.DSpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2206 : LocallyCompactSpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2207 : ¬(BaireSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_baireSpace
private theorem fact2208 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HeDcpo) :=
  propLogic11 _ _ _ fact2206 fact2207 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.HeDcpo)))
private theorem fact2209 : ¬(TopologyByExample.CSpace TopologyByExample.HeDcpo) :=
  propLogic34 _ _ _ fact2205 fact2203 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2210 : ¬(TopologyByExample.BSpace TopologyByExample.HeDcpo) :=
  propLogic2 _ _ fact2209 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2211 : TopologyByExample.CoreCompactSpace TopologyByExample.HeDcpo :=
  propLogic1 _ _ fact2206 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2212 : ¬(CompactSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_compactSpace
private theorem fact2213 : ¬(PrespectralSpace TopologyByExample.HeDcpo) :=
  propLogic100 _ _ _ _ fact2196 fact2205 fact2203 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2214 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HeDcpo) :=
  propLogic9 _ _ fact2212 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2215 : PreirreducibleSpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2216 : LocallyConnectedSpace TopologyByExample.HeDcpo :=
  propLogic0 _ _ fact2215 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.HeDcpo)))
private theorem fact2217 : ¬(ParacompactSpace TopologyByExample.HeDcpo) :=
  propLogic3 _ _ _ fact2215 fact2212 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2218 : ¬(ZeroDimensionalSpace TopologyByExample.HeDcpo) :=
  propLogic36 _ _ _ fact2216 fact2217 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2219 : ¬(Finite TopologyByExample.HeDcpo) :=
  propLogic9 _ _ fact2212 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2220 : ¬(SecondCountableTopology TopologyByExample.HeDcpo) :=
  propLogic9 _ _ fact2197 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2221 : ¬(Countable TopologyByExample.HeDcpo) :=
  propLogic163 _ _ _ _ fact2211 fact2196 fact2220 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-second-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2222 : T0Space TopologyByExample.HeDcpo :=
  propLogic0 _ _ fact2205 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.HeDcpo)))
private theorem fact2223 : ¬(TopologyByExample.TDSpace (sp82)) :=
  propLogic22 _ _ fact2199 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HeDcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2224 : Nonempty TopologyByExample.HeDcpo := by
  have h4727 : Nonempty TopologyByExample.HeDcpo := inferInstance
  exact h4727
private theorem fact2225 : ¬(T1Space (sp82)) :=
  have _h4728 : Nonempty TopologyByExample.HeDcpo := condition2224
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HeDcpo)))
private theorem fact2226 : ¬(TopologyByExample.KCSpace (sp82)) :=
  have _h4731 : Nonempty TopologyByExample.HeDcpo := condition2224
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2227 : ¬(T2Space (sp82)) :=
  have _h4734 : Nonempty TopologyByExample.HeDcpo := condition2224
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HeDcpo)))
private theorem fact2228 : TopologyByExample.DSpace (sp82) :=
  propLogic25 _ _ fact2205 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2229 : ¬(TopologyByExample.WellFilteredSpace (sp82)) :=
  propLogic22 _ _ fact2208 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HeDcpo)))
private theorem fact2230 : ¬(TopologyByExample.SoberSpace (sp82)) :=
  propLogic22 _ _ fact2203 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2231 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic22 _ _ fact2198 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HeDcpo)))
private theorem fact2232 : TopologyByExample.ScottTopologySpace (sp82) :=
  propLogic25 _ _ fact2196 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HeDcpo)))
private theorem fact2233 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic22 _ _ fact2210 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2234 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic22 _ _ fact2209 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2235 : TopologyByExample.CoreCompactSpace (sp82) :=
  propLogic25 _ _ fact2211 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2236 : CompactSpace (sp82) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2237 : LocallyCompactSpace (sp82) :=
  propLogic25 _ _ fact2206 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2238 : ¬(PrespectralSpace (sp82)) :=
  propLogic22 _ _ fact2213 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HeDcpo)))
private theorem fact2239 : ¬(TopologyByExample.CoherentSpace (sp82)) :=
  propLogic22 _ _ fact2201 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HeDcpo)))
private theorem fact2240 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic22 _ _ fact2214 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HeDcpo)))
private theorem fact2241 : ¬(ZeroDimensionalSpace (sp82)) :=
  have _h4763 : Nonempty TopologyByExample.HeDcpo := condition2224
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HeDcpo)))
private theorem fact2242 : ¬(Finite (sp82)) :=
  propLogic22 _ _ fact2219 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HeDcpo)))
private theorem fact2243 : ¬(Countable (sp82)) :=
  propLogic22 _ _ fact2221 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2244 : ¬(FirstCountableTopology (sp82)) :=
  propLogic22 _ _ fact2197 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2245 : ¬(SecondCountableTopology (sp82)) :=
  propLogic22 _ _ fact2220 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2246 : ¬(BaireSpace (sp82)) :=
  propLogic22 _ _ fact2207 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HeDcpo)))
private theorem fact2247 : T0Space (sp82) :=
  propLogic25 _ _ fact2222 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HeDcpo)))
private theorem fact2248 : ¬(TopologyByExample.TDSpace (sp80)) :=
  propLogic5 _ _ fact2199 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HeDcpo)))
private theorem fact2249 : ¬(T1Space (sp80)) :=
  have _h4780 : Nonempty TopologyByExample.HeDcpo := condition2224
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HeDcpo)))
private theorem fact2250 : ¬(TopologyByExample.KCSpace (sp80)) :=
  have _h4783 : Nonempty TopologyByExample.HeDcpo := condition2224
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2251 : ¬(T2Space (sp80)) :=
  have _h4786 : Nonempty TopologyByExample.HeDcpo := condition2224
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HeDcpo)))
private theorem fact2252 : TopologyByExample.DSpace (sp80) :=
  propLogic8 _ _ fact2205 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2253 : ¬(TopologyByExample.WellFilteredSpace (sp80)) :=
  propLogic5 _ _ fact2208 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HeDcpo)))
private theorem fact2254 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic5 _ _ fact2203 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2255 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic14 _ _ fact2198 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HeDcpo)))
private theorem fact2256 : TopologyByExample.ScottTopologySpace (sp80) :=
  propLogic19 _ _ _ fact2196 fact2205 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HeDcpo)))
private theorem fact2257 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic5 _ _ fact2210 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2258 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic5 _ _ fact2209 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2259 : TopologyByExample.CoreCompactSpace (sp80) :=
  propLogic8 _ _ fact2211 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2260 : ¬(CompactSpace (sp80)) :=
  propLogic5 _ _ fact2212 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2261 : LocallyCompactSpace (sp80) :=
  propLogic8 _ _ fact2206 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2262 : ¬(PrespectralSpace (sp80)) :=
  propLogic5 _ _ fact2213 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HeDcpo)))
private theorem fact2263 : ¬(TopologyByExample.CoherentSpace (sp80)) :=
  propLogic5 _ _ fact2201 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HeDcpo)))
private theorem fact2264 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic5 _ _ fact2214 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HeDcpo)))
private theorem fact2265 : ¬(ZeroDimensionalSpace (sp80)) :=
  have _h4815 : Nonempty TopologyByExample.HeDcpo := condition2224
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HeDcpo)))
private theorem fact2266 : ¬(Finite (sp80)) :=
  propLogic5 _ _ fact2219 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HeDcpo)))
private theorem fact2267 : ¬(Countable (sp80)) :=
  propLogic5 _ _ fact2221 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2268 : ¬(FirstCountableTopology (sp80)) :=
  propLogic5 _ _ fact2197 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2269 : ¬(SecondCountableTopology (sp80)) :=
  propLogic5 _ _ fact2220 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2270 : BaireSpace (sp80) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HeDcpo)))
private theorem fact2271 : T0Space (sp80) :=
  propLogic8 _ _ fact2222 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HeDcpo)))
private theorem fact2272 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic22 _ _ fact2248 («conditional_rule.open-extension-t-d» (X := (sp80)))
private theorem fact2273 : ¬(T1Space (sp60)) :=
  propLogic9 _ _ fact2272 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp60)))
private theorem fact2274 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic22 _ _ fact2263 («conditional_rule.open-extension-coherent» (X := (sp80)))
private theorem fact2275 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic9 _ _ fact2274 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp60)))
private theorem fact2276 : LocallyPathConnectedSpace (sp80) :=
  propLogic6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.HeDcpo)))
private theorem fact2277 : LocallyPathConnectedSpace (sp60) :=
  propLogic25 _ _ fact2276 («conditional_rule.open-extension-locally-path-connected» (X := (sp80)))
private theorem fact2278 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp80)) :=
  have _h4844 : Nonempty TopologyByExample.HeDcpo := condition2224
  propLogic17 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.HeDcpo)))
private theorem fact2279 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp60)) :=
  propLogic164 _ _ _ fact2278 («conditional_rule.open-extension-locally-arc-connected» (X := (sp80)))
private theorem fact2280 : ¬(T2Space (sp60)) :=
  propLogic3 _ _ _ fact2277 fact2279 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (sp60)))
private theorem fact2281 : TopologyByExample.DSpace (sp60) :=
  propLogic25 _ _ fact2252 («conditional_rule.open-extension-d-space» (X := (sp80)))
private theorem fact2282 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic22 _ _ fact2253 («conditional_rule.open-extension-well-filtered» (X := (sp80)))
private theorem fact2283 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic22 _ _ fact2254 («conditional_rule.open-extension-sober» (X := (sp80)))
private theorem fact2284 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic22 _ _ fact2255 («conditional_rule.open-extension-alexandrov» (X := (sp80)))
private theorem fact2285 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic25 _ _ fact2256 («conditional_rule.open-extension-scott» (X := (sp80)))
private theorem fact2286 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic22 _ _ fact2257 («conditional_rule.open-extension-b-space» (X := (sp80)))
private theorem fact2287 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic22 _ _ fact2258 («conditional_rule.open-extension-c-space» (X := (sp80)))
private theorem fact2288 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic25 _ _ fact2259 («conditional_rule.open-extension-core-compact» (X := (sp80)))
private theorem fact2289 : CompactSpace (sp60) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp80)))
private theorem fact2290 : LocallyCompactSpace (sp60) :=
  propLogic25 _ _ fact2261 («conditional_rule.open-extension-locally-compact» (X := (sp80)))
private theorem fact2291 : ¬(PrespectralSpace (sp60)) :=
  propLogic22 _ _ fact2262 («conditional_rule.open-extension-compact-open-basis» (X := (sp80)))
private theorem fact2292 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic22 _ _ fact2264 («conditional_rule.open-extension-noetherian» (X := (sp80)))
private theorem fact2293 : LocallyConnectedSpace (sp80) :=
  propLogic1 _ _ fact2276 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp80)))
private theorem fact2294 : LocallyConnectedSpace (sp60) :=
  propLogic25 _ _ fact2293 («conditional_rule.open-extension-locally-connected» (X := (sp80)))
private theorem fact2295 : TopologicalSpace.SeparableSpace (sp80) :=
  propLogic6 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2296 : TopologicalSpace.SeparableSpace (sp60) :=
  propLogic25 _ _ fact2295 («conditional_rule.open-extension-separable» (X := (sp80)))
private theorem fact2297 : ¬(SecondCountableTopology (sp60)) :=
  propLogic22 _ _ fact2269 («conditional_rule.open-extension-second-countable» (X := (sp80)))
private theorem fact2298 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic93 _ _ _ _ fact2294 fact2296 fact2297 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp60)))
private theorem fact2299 : ¬(Finite (sp60)) :=
  propLogic22 _ _ fact2266 («conditional_rule.open-extension-finite» (X := (sp80)))
private theorem fact2300 : ¬(Countable (sp60)) :=
  propLogic22 _ _ fact2267 («conditional_rule.open-extension-countable» (X := (sp80)))
private theorem fact2301 : ¬(FirstCountableTopology (sp60)) :=
  propLogic22 _ _ fact2268 («conditional_rule.open-extension-first-countable» (X := (sp80)))
private theorem fact2302 : BaireSpace (sp60) :=
  propLogic25 _ _ fact2270 («conditional_rule.open-extension-baire» (X := (sp80)))
private theorem fact2303 : T0Space (sp60) :=
  propLogic25 _ _ fact2271 («conditional_rule.open-extension-t0» (X := (sp80)))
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
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared02.fact1025, fact348, fact349, fact350, Shared02.fact997, Shared02.fact1034, Shared02.fact1023, Shared02.fact970, Shared02.fact1017, Shared02.fact974, Shared02.fact976, Shared02.fact992, Shared02.fact1680, Shared02.fact1009, Shared02.fact986, Shared02.fact982, Shared02.fact1013, fact351, Shared02.fact1001, Shared02.fact994, Shared02.fact1007, Shared02.fact1020, fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false Shared02.fact1025) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true Shared02.fact997) (dec_true Shared02.fact1034) (dec_false Shared02.fact1023) (dec_false Shared02.fact970) (dec_false Shared02.fact1017) (dec_false Shared02.fact974) (dec_false Shared02.fact976) (dec_false Shared02.fact992) (dec_false Shared02.fact1680) (dec_false Shared02.fact1009) (dec_false Shared02.fact986) (dec_true Shared02.fact982) (dec_false Shared02.fact1013) (dec_false fact351) (dec_false Shared02.fact1001) (dec_true Shared02.fact994) (dec_false Shared02.fact1007) (dec_false Shared02.fact1020) (dec_false fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared02.fact1028, realises171⟩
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
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨Shared02.fact1026, fact379, fact380, fact381, Shared02.fact998, Shared02.fact1035, Shared02.fact1024, Shared02.fact971, Shared02.fact1018, Shared02.fact975, Shared02.fact977, Shared02.fact993, Shared02.fact984, Shared02.fact1010, Shared02.fact987, Shared02.fact983, Shared02.fact1014, fact382, Shared02.fact1002, Shared02.fact995, Shared02.fact1008, Shared02.fact1021, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false Shared02.fact1026) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true Shared02.fact998) (dec_true Shared02.fact1035) (dec_false Shared02.fact1024) (dec_false Shared02.fact971) (dec_false Shared02.fact1018) (dec_false Shared02.fact975) (dec_false Shared02.fact977) (dec_false Shared02.fact993) (dec_true Shared02.fact984) (dec_false Shared02.fact1010) (dec_false Shared02.fact987) (dec_true Shared02.fact983) (dec_false Shared02.fact1014) (dec_false fact382) (dec_false Shared02.fact1002) (dec_true Shared02.fact995) (dec_false Shared02.fact1008) (dec_false Shared02.fact1021) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, Shared02.fact1029, realises187⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact397, fact403, fact406, fact407, fact418, fact421, fact422, fact428, fact429, fact431, fact432, fact434, fact438, fact440, fact445, fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact397) (dec_false fact403) (dec_false fact406) (dec_false fact407) (dec_false fact418) (dec_false fact421) (dec_false fact422) (dec_false fact428) (dec_false fact429) (dec_false fact431) (dec_false fact432) (dec_false fact434) (dec_false fact438) (dec_true fact440) (dec_false fact445) (dec_false fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact448, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact472, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact473, fact474, fact475, fact476, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact489, fact491, fact493, fact495, fact497, fact499, fact500, fact501, fact503, fact505, fact507, fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_false fact497) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact503) (dec_true fact505) (dec_false fact507) (dec_false fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact510, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact534, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact558, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact559, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact559) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_true fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact583, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact584, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact584) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_true fact605) (dec_false fact606) (dec_false fact607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact608, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact609, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact609) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_true fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact634, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact635, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact635) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact659, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact660, fact661, fact662, fact663, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact673, fact675, fact677, fact680, fact682, fact684, fact685, fact686, fact688, fact690, fact692, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact673) (dec_true fact675) (dec_true fact677) (dec_false fact680) (dec_false fact682) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact688) (dec_true fact690) (dec_false fact692) (dec_false fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact695, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_false fact717) (dec_false fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact719, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared02.fact1566, Shared02.fact1570, fact720, fact721, Shared02.fact1561, fact722, fact723, fact724, fact725, fact726, fact727, Shared02.fact1558, Shared02.fact1556, fact728, fact729, fact730, fact731, fact732, fact733, Shared02.fact1559, Shared02.fact1563, Shared02.fact1564, fact734⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true Shared02.fact1566) (dec_true Shared02.fact1570) (dec_false fact720) (dec_false fact721) (dec_true Shared02.fact1561) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true Shared02.fact1558) (dec_true Shared02.fact1556) (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false Shared02.fact1559) (dec_true Shared02.fact1563) (dec_false Shared02.fact1564) (dec_false fact734)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared02.fact1568, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact759, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact783, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact807, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact831, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact832) (dec_true fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact855, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact856, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact856) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_false fact878) (dec_false fact879)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact880, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact881, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact881) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_true fact902) (dec_false fact903) (dec_false fact904)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact905, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact906, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact906) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact930, realises275⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_true fact943) (dec_true fact944) (dec_false fact945) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact952) (dec_false fact953) (dec_false fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact955, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_true fact968) (dec_true fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_false fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact979, realises291⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact983, fact986, fact987, fact988, fact990, fact993, fact995, fact998, fact1000, fact1003, fact1004, fact1007, fact1011, fact1012, fact1018, fact1019, fact1021, fact1022, fact1025, fact1028, fact1029, fact1030, fact1034⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact983) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact990) (dec_true fact993) (dec_true fact995) (dec_false fact998) (dec_false fact1000) (dec_false fact1003) (dec_false fact1004) (dec_true fact1007) (dec_false fact1011) (dec_true fact1012) (dec_false fact1018) (dec_false fact1019) (dec_false fact1021) (dec_false fact1022) (dec_false fact1025) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1034)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1036, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_true fact1042) (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact1061, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact982, fact981, fact991, fact980, fact989, fact992, fact994, fact997, fact999, fact1002, fact1001, fact1006, fact1010, fact1005, fact1017, fact1052, fact1020, fact1016, fact1024, fact1027, fact996, fact1023, fact1033⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact982) (dec_true fact981) (dec_true fact991) (dec_true fact980) (dec_true fact989) (dec_true fact992) (dec_true fact994) (dec_false fact997) (dec_false fact999) (dec_false fact1002) (dec_false fact1001) (dec_true fact1006) (dec_false fact1010) (dec_true fact1005) (dec_false fact1017) (dec_true fact1052) (dec_false fact1020) (dec_false fact1016) (dec_false fact1024) (dec_false fact1027) (dec_false fact996) (dec_false fact1023) (dec_true fact1033)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact1035, realises616⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_true fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1085, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1109, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1110, fact1111, fact1113, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1112, fact1129, fact1136, fact1137, fact1138, fact1134, fact1139, fact1140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1110) (dec_false fact1111) (dec_false fact1113) (dec_false fact1117) (dec_true fact1118) (dec_true fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1112) (dec_false fact1129) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1134) (dec_false fact1139) (dec_true fact1140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1141, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1142, fact1151, fact1153, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1152, fact1169, fact1172, fact1173, fact1143, fact1149, fact1174, fact1175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1142) (dec_false fact1151) (dec_false fact1153) (dec_false fact1157) (dec_true fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1152) (dec_false fact1169) (dec_false fact1172) (dec_false fact1173) (dec_true fact1143) (dec_false fact1149) (dec_false fact1174) (dec_true fact1175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1176, realises689⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_false fact1198) (dec_true fact1199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1200, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_true fact1221) (dec_false fact1222) (dec_true fact1224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1225, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1247) (dec_true fact1248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1249, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_false fact1271) (dec_true fact1272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1273, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1274, fact1275, fact1276, fact1277, fact1278, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_true fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_false fact1296) (dec_true fact1297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1298, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303) (dec_true fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_true fact1321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1322, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1323, fact1324, fact1325, fact1326, fact478, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact488, fact490, fact492, fact494, fact496, fact498, fact1333, fact1334, fact502, fact504, fact506, fact1335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact478) (dec_true fact1327) (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact488) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_false fact498) (dec_false fact1333) (dec_false fact1334) (dec_false fact502) (dec_true fact504) (dec_false fact506) (dec_true fact1335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact509, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1336, fact1338, fact1340, fact1344, fact1337, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1339, fact1355, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1336) (dec_false fact1338) (dec_false fact1340) (dec_false fact1344) (dec_false fact1337) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1339) (dec_false fact1355) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_true fact1370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1371, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1372, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1372) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_true fact1395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1396, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1397, fact1398, fact1400, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1399, fact1416, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1397) (dec_false fact1398) (dec_false fact1400) (dec_false fact1404) (dec_true fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1399) (dec_false fact1416) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_true fact1431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1432, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1433, fact1451, fact1453, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1452, fact1468, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1433) (dec_false fact1451) (dec_false fact1453) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1452) (dec_false fact1468) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_false fact1481) (dec_true fact1482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1483, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1484, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1484) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_true fact1507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1508, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_true fact1531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1532, realises754⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1533, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1533) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_true fact1557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1558, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1559, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1559) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1581) (dec_true fact1582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1583, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1584, fact1585, fact1586, fact1587, fact1588, fact1590, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1590) (dec_true fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_false fact1607) (dec_true fact1610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1611, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1612, fact1613, fact1614, fact1615, fact664, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact672, fact674, fact676, fact679, fact681, fact683, fact1622, fact1623, fact687, fact689, fact691, fact1624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1612) (dec_true fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact664) (dec_true fact1616) (dec_true fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact672) (dec_true fact674) (dec_true fact676) (dec_false fact679) (dec_false fact681) (dec_false fact683) (dec_false fact1622) (dec_false fact1623) (dec_false fact687) (dec_true fact689) (dec_false fact691) (dec_true fact1624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact694, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_false fact1646) (dec_true fact1647)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1648, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_true fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_false fact1670) (dec_true fact1671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1672, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_true fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_false fact1694) (dec_true fact1695)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1696, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_true fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_true fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_true fact1717) (dec_false fact1718) (dec_true fact1719)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1720, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_true fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_true fact1741) (dec_false fact1742) (dec_true fact1743)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1744, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_true fact1749) (dec_true fact1750) (dec_true fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_true fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_true fact1765) (dec_false fact1766) (dec_true fact1767)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1768, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact401, fact400, fact424, fact411, fact477, fact1279, fact412, fact396, fact402, fact405, fact404, fact417, fact420, fact416, fact427, fact750, fact430, fact426, fact433, fact437, fact439, fact444, fact1223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact401) (dec_true fact400) (dec_true fact424) (dec_true fact411) (dec_true fact477) (dec_true fact1279) (dec_true fact412) (dec_false fact396) (dec_false fact402) (dec_false fact405) (dec_false fact404) (dec_false fact417) (dec_false fact420) (dec_false fact416) (dec_false fact427) (dec_true fact750) (dec_false fact430) (dec_false fact426) (dec_false fact433) (dec_false fact437) (dec_true fact439) (dec_false fact444) (dec_true fact1223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact447, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1769, fact1771, fact1773, fact1777, fact1770, fact1772, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1769) (dec_false fact1771) (dec_false fact1773) (dec_false fact1777) (dec_false fact1770) (dec_false fact1772) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_true fact1784) (dec_false fact1785) (dec_false fact1786) (dec_true fact1787) (dec_false fact1788) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_true fact1800) (dec_false fact1801) (dec_true fact1802)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1803, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1804, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1804) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_true fact1817) (dec_false fact1818) (dec_false fact1819) (dec_true fact1820) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_true fact1825) (dec_false fact1826) (dec_true fact1827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1828, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1829, fact1830, fact1832, fact1836, fact1837, fact1831, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1829) (dec_false fact1830) (dec_false fact1832) (dec_false fact1836) (dec_true fact1837) (dec_false fact1831) (dec_false fact1838) (dec_false fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_true fact1844) (dec_false fact1845) (dec_false fact1846) (dec_true fact1847) (dec_false fact1848) (dec_false fact1857) (dec_false fact1858) (dec_false fact1859) (dec_true fact1860) (dec_false fact1861) (dec_true fact1862)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1863, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1864, fact1872, fact1874, fact1871, fact1875, fact1873, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1866, fact1885, fact1894, fact1895, fact1896, fact1865, fact1897, fact1867⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1864) (dec_false fact1872) (dec_false fact1874) (dec_false fact1871) (dec_true fact1875) (dec_false fact1873) (dec_false fact1876) (dec_false fact1877) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_false fact1881) (dec_true fact1882) (dec_false fact1883) (dec_false fact1884) (dec_true fact1866) (dec_false fact1885) (dec_false fact1894) (dec_false fact1895) (dec_false fact1896) (dec_true fact1865) (dec_false fact1897) (dec_true fact1867)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1898, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1899, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1899) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_true fact1904) (dec_true fact1905) (dec_true fact1906) (dec_false fact1907) (dec_false fact1908) (dec_false fact1909) (dec_false fact1910) (dec_false fact1911) (dec_true fact1912) (dec_false fact1913) (dec_false fact1914) (dec_true fact1915) (dec_false fact1916) (dec_false fact1917) (dec_false fact1918) (dec_false fact1919) (dec_true fact1920) (dec_false fact1921) (dec_true fact1922)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1923, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932, fact1933, fact1934, fact1935, fact1936, fact1937, fact1938, fact1939, fact1940, fact1941, fact1942, fact1943, fact1944, fact1945, fact1946⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1924) (dec_false fact1925) (dec_false fact1926) (dec_false fact1927) (dec_true fact1928) (dec_true fact1929) (dec_true fact1930) (dec_false fact1931) (dec_false fact1932) (dec_false fact1933) (dec_false fact1934) (dec_false fact1935) (dec_true fact1936) (dec_false fact1937) (dec_false fact1938) (dec_true fact1939) (dec_false fact1940) (dec_false fact1941) (dec_false fact1942) (dec_false fact1943) (dec_true fact1944) (dec_false fact1945) (dec_true fact1946)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1947, realises823⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1948, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955, fact1956, fact1957, fact1958, fact1959, fact1960, fact1961, fact1962, fact1963, fact1964, fact1965, fact1966, fact1967, fact1968, fact1969, fact1970, fact1971⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1948) (dec_false fact1950) (dec_false fact1951) (dec_false fact1952) (dec_true fact1953) (dec_false fact1954) (dec_false fact1955) (dec_false fact1956) (dec_false fact1957) (dec_false fact1958) (dec_false fact1959) (dec_true fact1960) (dec_true fact1961) (dec_true fact1962) (dec_false fact1963) (dec_true fact1964) (dec_false fact1965) (dec_false fact1966) (dec_false fact1967) (dec_false fact1968) (dec_true fact1969) (dec_false fact1970) (dec_true fact1971)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1972, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1973, fact1975, fact1976, fact1977, fact1978, fact1979, fact1980, fact1981, fact1982, fact1983, fact1984, fact1985, fact1986, fact1987, fact1988, fact1989, fact1990, fact1991, fact1992, fact1993, fact1994, fact1995, fact1996⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1973) (dec_false fact1975) (dec_false fact1976) (dec_false fact1977) (dec_true fact1978) (dec_false fact1979) (dec_false fact1980) (dec_false fact1981) (dec_false fact1982) (dec_false fact1983) (dec_false fact1984) (dec_true fact1985) (dec_true fact1986) (dec_true fact1987) (dec_false fact1988) (dec_true fact1989) (dec_false fact1990) (dec_false fact1991) (dec_false fact1992) (dec_false fact1993) (dec_true fact1994) (dec_false fact1995) (dec_true fact1996)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1997, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1998, fact1999, fact2000, fact2001, fact2002, fact2003, fact2004, fact2005, fact2006, fact2007, fact2008, fact2009, fact2010, fact2011, fact2012, fact2013, fact2014, fact2015, fact2016, fact2017, fact2018, fact2019, fact2020⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1998) (dec_false fact1999) (dec_false fact2000) (dec_false fact2001) (dec_true fact2002) (dec_true fact2003) (dec_true fact2004) (dec_false fact2005) (dec_false fact2006) (dec_false fact2007) (dec_false fact2008) (dec_true fact2009) (dec_true fact2010) (dec_true fact2011) (dec_false fact2012) (dec_true fact2013) (dec_false fact2014) (dec_false fact2015) (dec_false fact2016) (dec_false fact2017) (dec_true fact2018) (dec_false fact2019) (dec_true fact2020)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact2021, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨Shared02.fact816, Shared02.fact809, Shared02.fact820, Shared02.fact808, Shared02.fact832, fact1589, fact1591, Shared02.fact815, Shared02.fact838, Shared02.fact818, Shared02.fact817, Shared02.fact831, Shared02.fact819, Shared02.fact830, Shared02.fact827, fact946, Shared02.fact837, Shared02.fact826, Shared02.fact834, Shared02.fact813, Shared02.fact835, Shared02.fact833, fact1609⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true Shared02.fact816) (dec_true Shared02.fact809) (dec_true Shared02.fact820) (dec_true Shared02.fact808) (dec_true Shared02.fact832) (dec_true fact1589) (dec_true fact1591) (dec_false Shared02.fact815) (dec_false Shared02.fact838) (dec_false Shared02.fact818) (dec_false Shared02.fact817) (dec_true Shared02.fact831) (dec_true Shared02.fact819) (dec_true Shared02.fact830) (dec_false Shared02.fact827) (dec_true fact946) (dec_false Shared02.fact837) (dec_false Shared02.fact826) (dec_false Shared02.fact834) (dec_false Shared02.fact813) (dec_true Shared02.fact835) (dec_false Shared02.fact833) (dec_true fact1609)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, Shared02.fact839, realises843⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact2022, fact2024, fact2025, fact2026, fact2027, fact2028, fact2029, fact2030, fact2031, fact2032, fact2033, fact2034, fact2035, fact2036, fact2037, fact2038, fact2039, fact2040, fact2041, fact2042, fact2043, fact2044, fact2045⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact2022) (dec_false fact2024) (dec_false fact2025) (dec_false fact2026) (dec_false fact2027) (dec_false fact2028) (dec_false fact2029) (dec_false fact2030) (dec_false fact2031) (dec_false fact2032) (dec_false fact2033) (dec_true fact2034) (dec_false fact2035) (dec_false fact2036) (dec_false fact2037) (dec_true fact2038) (dec_false fact2039) (dec_false fact2040) (dec_false fact2041) (dec_false fact2042) (dec_true fact2043) (dec_true fact2044) (dec_true fact2045)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact2046, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact2047, fact2049, fact2051, fact2055, fact2048, fact2050, fact2056, fact2057, fact2058, fact2059, fact2060, fact2061, fact2062, fact2063, fact2064, fact2065, fact2066, fact2069, fact2070, fact2071, fact2072, fact2073, fact2074⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact2047) (dec_false fact2049) (dec_false fact2051) (dec_false fact2055) (dec_false fact2048) (dec_false fact2050) (dec_false fact2056) (dec_false fact2057) (dec_false fact2058) (dec_false fact2059) (dec_false fact2060) (dec_true fact2061) (dec_true fact2062) (dec_false fact2063) (dec_false fact2064) (dec_true fact2065) (dec_false fact2066) (dec_false fact2069) (dec_false fact2070) (dec_false fact2071) (dec_true fact2072) (dec_true fact2073) (dec_true fact2074)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact2075, realises965⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact2081, fact2086, fact2092, fact2095, fact2097, fact2098, fact2102, fact2105, fact2107, fact2109, fact2111, fact2114, fact2117, fact2119, fact2121, fact2123, fact2125, fact2128, fact2131, fact2133, fact2137, fact2139, fact2140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact2081) (dec_false fact2086) (dec_false fact2092) (dec_false fact2095) (dec_false fact2097) (dec_false fact2098) (dec_false fact2102) (dec_false fact2105) (dec_false fact2107) (dec_false fact2109) (dec_false fact2111) (dec_true fact2114) (dec_false fact2117) (dec_true fact2119) (dec_false fact2121) (dec_false fact2123) (dec_false fact2125) (dec_false fact2128) (dec_false fact2131) (dec_true fact2133) (dec_true fact2137) (dec_true fact2139) (dec_false fact2140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact2143, realises1123⟩
-- 00000000000100000001110: sum(product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1273 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact2144, fact2145, fact2146, fact2147, fact2148, fact2149, fact2150, fact2151, fact2152, fact2153, fact2154, fact2155, fact2156, fact2157, fact2158, fact2159, fact2160, fact2161, fact2162, fact2163, fact2164, fact2165, fact2166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1273 : Core.studyRow ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  Core.mk_realises 3672064 (dec_false fact2144) (dec_false fact2145) (dec_false fact2146) (dec_false fact2147) (dec_false fact2148) (dec_false fact2149) (dec_false fact2150) (dec_false fact2151) (dec_false fact2152) (dec_false fact2153) (dec_false fact2154) (dec_true fact2155) (dec_false fact2156) (dec_false fact2157) (dec_false fact2158) (dec_false fact2159) (dec_false fact2160) (dec_false fact2161) (dec_false fact2162) (dec_true fact2163) (dec_true fact2164) (dec_true fact2165) (dec_false fact2166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact2167, realises1273⟩
-- 11001100000000000001001: alexandroff-duplicate(sum(two-limit-sequence, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1355 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact2169, fact2168, fact2170, fact2171, fact2172, fact2173, fact2174, fact2176, fact2180, fact2182, fact2184, fact2185, fact2186, fact2183, fact2181, fact2187, fact2188, fact2191, fact2192, fact2177, fact2175, fact2193, fact2194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1355 : Core.studyRow (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718643 : Nat).testBit i.val) :=
  Core.mk_realises 4718643 (dec_true fact2169) (dec_true fact2168) (dec_false fact2170) (dec_false fact2171) (dec_true fact2172) (dec_true fact2173) (dec_false fact2174) (dec_false fact2176) (dec_false fact2180) (dec_false fact2182) (dec_false fact2184) (dec_false fact2185) (dec_false fact2186) (dec_false fact2183) (dec_false fact2181) (dec_false fact2187) (dec_false fact2188) (dec_false fact2191) (dec_false fact2192) (dec_true fact2177) (dec_false fact2175) (dec_false fact2193) (dec_true fact2194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718643 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact2195, realises1355⟩
-- 00001000100101000000000: he-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1422 : (¬(TopologyByExample.TDSpace TopologyByExample.HeDcpo)) ∧ (¬(T1Space TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HeDcpo)) ∧ (¬(T2Space TopologyByExample.HeDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.HeDcpo) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HeDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HeDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.HeDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HeDcpo)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HeDcpo) ∧ (¬(CompactSpace TopologyByExample.HeDcpo)) ∧ (LocallyCompactSpace TopologyByExample.HeDcpo) ∧ (¬(PrespectralSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HeDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HeDcpo)) ∧ (¬(Finite TopologyByExample.HeDcpo)) ∧ (¬(Countable TopologyByExample.HeDcpo)) ∧ (¬(FirstCountableTopology TopologyByExample.HeDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.HeDcpo)) ∧ (¬(BaireSpace TopologyByExample.HeDcpo)) := ⟨fact2199, fact2200, fact2202, fact2204, fact2205, fact2208, fact2203, fact2198, fact2196, fact2210, fact2209, fact2211, fact2212, fact2206, fact2213, fact2201, fact2214, fact2218, fact2219, fact2221, fact2197, fact2220, fact2207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1422 : Core.studyRow (TopologyByExample.HeDcpo) = (fun i ↦ (10512 : Nat).testBit i.val) :=
  Core.mk_realises 10512 (dec_false fact2199) (dec_false fact2200) (dec_false fact2202) (dec_false fact2204) (dec_true fact2205) (dec_false fact2208) (dec_false fact2203) (dec_false fact2198) (dec_true fact2196) (dec_false fact2210) (dec_false fact2209) (dec_true fact2211) (dec_false fact2212) (dec_true fact2206) (dec_false fact2213) (dec_false fact2201) (dec_false fact2214) (dec_false fact2218) (dec_false fact2219) (dec_false fact2221) (dec_false fact2197) (dec_false fact2220) (dec_false fact2207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10512 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HeDcpo), inferInstance, fact2222, realises1422⟩
-- 00001000100111000000000: open-extension(he-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1423 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) := ⟨fact2223, fact2225, fact2226, fact2227, fact2228, fact2229, fact2230, fact2231, fact2232, fact2233, fact2234, fact2235, fact2236, fact2237, fact2238, fact2239, fact2240, fact2241, fact2242, fact2243, fact2244, fact2245, fact2246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1423 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)) = (fun i ↦ (14608 : Nat).testBit i.val) :=
  Core.mk_realises 14608 (dec_false fact2223) (dec_false fact2225) (dec_false fact2226) (dec_false fact2227) (dec_true fact2228) (dec_false fact2229) (dec_false fact2230) (dec_false fact2231) (dec_true fact2232) (dec_false fact2233) (dec_false fact2234) (dec_true fact2235) (dec_true fact2236) (dec_true fact2237) (dec_false fact2238) (dec_false fact2239) (dec_false fact2240) (dec_false fact2241) (dec_false fact2242) (dec_false fact2243) (dec_false fact2244) (dec_false fact2245) (dec_false fact2246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)), inferInstance, fact2247, realises1423⟩
-- 00001000100101000000001: closed-extension(he-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1424 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) := ⟨fact2248, fact2249, fact2250, fact2251, fact2252, fact2253, fact2254, fact2255, fact2256, fact2257, fact2258, fact2259, fact2260, fact2261, fact2262, fact2263, fact2264, fact2265, fact2266, fact2267, fact2268, fact2269, fact2270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1424 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)) = (fun i ↦ (4204816 : Nat).testBit i.val) :=
  Core.mk_realises 4204816 (dec_false fact2248) (dec_false fact2249) (dec_false fact2250) (dec_false fact2251) (dec_true fact2252) (dec_false fact2253) (dec_false fact2254) (dec_false fact2255) (dec_true fact2256) (dec_false fact2257) (dec_false fact2258) (dec_true fact2259) (dec_false fact2260) (dec_true fact2261) (dec_false fact2262) (dec_false fact2263) (dec_false fact2264) (dec_false fact2265) (dec_false fact2266) (dec_false fact2267) (dec_false fact2268) (dec_false fact2269) (dec_true fact2270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1424 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)), inferInstance, fact2271, realises1424⟩
-- 00001000100111000000001: open-extension(closed-extension(he-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1425 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) := ⟨fact2272, fact2273, fact2275, fact2280, fact2281, fact2282, fact2283, fact2284, fact2285, fact2286, fact2287, fact2288, fact2289, fact2290, fact2291, fact2274, fact2292, fact2298, fact2299, fact2300, fact2301, fact2297, fact2302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1425 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) = (fun i ↦ (4208912 : Nat).testBit i.val) :=
  Core.mk_realises 4208912 (dec_false fact2272) (dec_false fact2273) (dec_false fact2275) (dec_false fact2280) (dec_true fact2281) (dec_false fact2282) (dec_false fact2283) (dec_false fact2284) (dec_true fact2285) (dec_false fact2286) (dec_false fact2287) (dec_true fact2288) (dec_true fact2289) (dec_true fact2290) (dec_false fact2291) (dec_false fact2274) (dec_false fact2292) (dec_false fact2298) (dec_false fact2299) (dec_false fact2300) (dec_false fact2301) (dec_false fact2297) (dec_true fact2302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))), inferInstance, fact2303, realises1425⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
