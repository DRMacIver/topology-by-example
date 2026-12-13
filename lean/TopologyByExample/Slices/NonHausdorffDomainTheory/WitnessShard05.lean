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
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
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
import TopologyByExample.Theorems.MediumCluster2MainClosures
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
import TopologyByExample.Theorems.PolishSpacesProperties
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
import TopologyByExample.Theorems.TailCleanup2MainClosures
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
  propLogic51 _ _ _ Shared01.fact1243 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp26)) :=
  propLogic51 _ _ _ Shared01.fact1245 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic51 _ _ _ Shared01.fact1240 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp26)) :=
  propLogic49 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp26) :=
  propLogic52 _ _ _ Shared03.fact520 Shared01.fact1237 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic52 _ _ _ Shared03.fact537 Shared01.fact1249 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic49 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact530 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact508 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact507 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact518 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact504 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic51 _ _ _ Shared01.fact1234 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact528 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact538 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp26)) :=
  propLogic49 _ _ _ Shared03.fact523 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp26)) :=
  propLogic51 _ _ _ Shared01.fact1236 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp26)) :=
  propLogic49 _ _ _ Shared03.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp26)) :=
  propLogic49 _ _ _ Shared03.fact531 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp26)) :=
  propLogic49 _ _ _ Shared03.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp26) :=
  propLogic52 _ _ _ Shared03.fact534 Shared01.fact1244 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact165 Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp59) :=
  propLogic87 _ _ _ Shared03.fact139 Shared03.fact512 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic50 _ _ _ Shared02.fact2018 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp59)) :=
  propLogic53 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp59) :=
  propLogic87 _ _ _ Shared03.fact140 Shared03.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic87 _ _ _ Shared02.fact1369 Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic53 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact530 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact508 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact507 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact518 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact504 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic50 _ _ _ Shared03.fact115 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact528 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact538 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp59)) :=
  propLogic53 _ _ _ Shared03.fact523 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp59)) :=
  propLogic50 _ _ _ Shared03.fact136 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp59)) :=
  propLogic53 _ _ _ Shared03.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp59)) :=
  propLogic53 _ _ _ Shared03.fact531 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp59)) :=
  propLogic53 _ _ _ Shared03.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp59) :=
  propLogic87 _ _ _ Shared03.fact169 Shared03.fact534 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic18 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp26)))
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
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact52 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h106 : Nonempty (sp26) := condition50
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact53 : ¬(T2Space (sp10)) :=
  have _h109 : Nonempty (sp26) := condition50
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact54 : TopologyByExample.DSpace (sp10) :=
  propLogic16 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact55 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic16 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact56 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic18 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact57 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic18 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact58 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic18 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact59 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic18 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact60 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic18 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact61 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic18 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact62 : CompactSpace (sp10) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact63 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic18 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact64 : ¬(PrespectralSpace (sp10)) :=
  propLogic18 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact65 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic18 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact66 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic18 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact67 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h138 : Nonempty (sp26) := condition50
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact68 : ¬(Finite (sp10)) :=
  propLogic18 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact69 : ¬(Countable (sp10)) :=
  propLogic18 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact70 : ¬(FirstCountableTopology (sp10)) :=
  propLogic18 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact71 : ¬(SecondCountableTopology (sp10)) :=
  propLogic18 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact72 : ¬(BaireSpace (sp10)) :=
  propLogic18 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact73 : T0Space (sp10) :=
  propLogic16 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact74 : TopologyByExample.TDSpace (sp33) :=
  propLogic16 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp59)))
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
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact78 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h161 : Nonempty (sp59) := condition76
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact79 : ¬(T2Space (sp33)) :=
  have _h164 : Nonempty (sp59) := condition76
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact80 : TopologyByExample.DSpace (sp33) :=
  propLogic16 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact81 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic16 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact82 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact83 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic18 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact84 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic18 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact85 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact86 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact87 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic18 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact88 : CompactSpace (sp33) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact89 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic18 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact90 : ¬(PrespectralSpace (sp33)) :=
  propLogic18 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact91 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic18 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact92 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic18 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h193 : Nonempty (sp59) := condition76
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact94 : ¬(Finite (sp33)) :=
  propLogic18 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact95 : ¬(Countable (sp33)) :=
  propLogic18 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact96 : ¬(FirstCountableTopology (sp33)) :=
  propLogic18 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact97 : ¬(SecondCountableTopology (sp33)) :=
  propLogic18 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact98 : ¬(BaireSpace (sp33)) :=
  propLogic18 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact99 : T0Space (sp33) :=
  propLogic16 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact100 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic50 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact101 : ¬(T1Space (sp56)) :=
  propLogic50 _ _ _ Shared03.fact1851 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic50 _ _ _ Shared01.fact1239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(T2Space (sp56)) :=
  propLogic53 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : TopologyByExample.DSpace (sp56) :=
  propLogic87 _ _ _ Shared03.fact1152 Shared03.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic87 _ _ _ Shared03.fact982 Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic53 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact530 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact508 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact507 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(CompactSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact518 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact504 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(PrespectralSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic87 _ _ _ Shared01.fact1330 Shared03.fact517 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact528 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact538 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(Finite (sp56)) :=
  propLogic53 _ _ _ Shared03.fact523 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : ¬(Countable (sp56)) :=
  propLogic50 _ _ _ Shared03.fact1842 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : ¬(FirstCountableTopology (sp56)) :=
  propLogic53 _ _ _ Shared03.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact121 : ¬(SecondCountableTopology (sp56)) :=
  propLogic53 _ _ _ Shared03.fact531 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact122 : ¬(BaireSpace (sp56)) :=
  propLogic53 _ _ _ Shared03.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact123 : T0Space (sp56) :=
  propLogic87 _ _ _ Shared03.fact1003 Shared03.fact534 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact124 : TopologyByExample.TDSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact888 Shared01.fact829 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact125 : ¬(T1Space (sp40)) :=
  propLogic44 _ _ _ Shared01.fact832 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact126 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact817 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact127 : ¬(T2Space (sp40)) :=
  propLogic44 _ _ _ Shared01.fact833 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact128 : TopologyByExample.DSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact874 Shared01.fact808 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact129 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact892 Shared01.fact836 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact130 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact827 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact131 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic44 _ _ _ Shared01.fact785 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact132 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact823 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact133 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact788 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact134 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact798 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact135 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact806 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact136 : ¬(CompactSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact137 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact818 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact138 : ¬(PrespectralSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact803 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact139 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact865 Shared01.fact801 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact140 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact820 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact837 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact142 : ¬(Finite (sp40)) :=
  propLogic44 _ _ _ Shared01.fact811 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact143 : ¬(Countable (sp40)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact144 : ¬(FirstCountableTopology (sp40)) :=
  propLogic44 _ _ _ Shared01.fact816 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact145 : ¬(SecondCountableTopology (sp40)) :=
  propLogic44 _ _ _ Shared01.fact825 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact146 : ¬(BaireSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact797 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact147 : T0Space (sp40) :=
  propLogic55 _ _ _ Shared03.fact890 Shared01.fact831 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact148 : TopologyByExample.TDSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact888 Shared03.fact533 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact149 : T1Space (sp73) :=
  propLogic55 _ _ _ Shared03.fact891 Shared03.fact512 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact150 : TopologyByExample.KCSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact864 Shared03.fact527 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact151 : ¬(T2Space (sp73)) :=
  propLogic44 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact152 : TopologyByExample.DSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact874 Shared03.fact520 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact153 : TopologyByExample.WellFilteredSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact892 Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact154 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact532 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact155 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic44 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact156 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact530 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact508 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact158 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact507 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact521 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : ¬(CompactSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact518 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact161 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact504 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact162 : ¬(PrespectralSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact163 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact865 Shared03.fact517 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact164 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact528 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact538 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(Finite (sp73)) :=
  propLogic44 _ _ _ Shared03.fact523 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact167 : ¬(Countable (sp73)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact168 : ¬(FirstCountableTopology (sp73)) :=
  propLogic44 _ _ _ Shared03.fact526 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact169 : ¬(SecondCountableTopology (sp73)) :=
  propLogic44 _ _ _ Shared03.fact531 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact170 : ¬(BaireSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact516 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact171 : T0Space (sp73) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact534 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic18 _ _ fact100 («conditional_rule.open-extension-t-d» (X := (sp56)))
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
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact176 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h360 : Nonempty (sp56) := condition174
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact177 : ¬(T2Space (sp29)) :=
  have _h363 : Nonempty (sp56) := condition174
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact178 : TopologyByExample.DSpace (sp29) :=
  propLogic16 _ _ fact104 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact179 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic16 _ _ fact105 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact180 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic18 _ _ fact106 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact181 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic18 _ _ fact107 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic18 _ _ fact108 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact183 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic18 _ _ fact109 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact184 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic18 _ _ fact110 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact185 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic18 _ _ fact111 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact186 : CompactSpace (sp29) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact187 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic18 _ _ fact113 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact188 : ¬(PrespectralSpace (sp29)) :=
  propLogic18 _ _ fact114 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic16 _ _ fact115 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact190 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic18 _ _ fact116 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h392 : Nonempty (sp56) := condition174
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact192 : ¬(Finite (sp29)) :=
  propLogic18 _ _ fact118 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact193 : ¬(Countable (sp29)) :=
  propLogic18 _ _ fact119 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact194 : ¬(FirstCountableTopology (sp29)) :=
  propLogic18 _ _ fact120 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact195 : ¬(SecondCountableTopology (sp29)) :=
  propLogic18 _ _ fact121 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact196 : ¬(BaireSpace (sp29)) :=
  propLogic18 _ _ fact122 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact197 : T0Space (sp29) :=
  propLogic16 _ _ fact123 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact198 : TopologyByExample.TDSpace (sp43) :=
  propLogic16 _ _ fact148 («conditional_rule.open-extension-t-d» (X := (sp73)))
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
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact203 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h418 : Nonempty (sp73) := condition201
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact204 : ¬(T2Space (sp43)) :=
  have _h421 : Nonempty (sp73) := condition201
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact205 : TopologyByExample.DSpace (sp43) :=
  propLogic16 _ _ fact152 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact206 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic16 _ _ fact153 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact207 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic18 _ _ fact154 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact208 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic18 _ _ fact155 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic18 _ _ fact156 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact210 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic18 _ _ fact157 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact211 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic18 _ _ fact158 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact212 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic18 _ _ fact159 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact213 : CompactSpace (sp43) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact214 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic18 _ _ fact161 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact215 : ¬(PrespectralSpace (sp43)) :=
  propLogic18 _ _ fact162 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact216 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic16 _ _ fact163 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic18 _ _ fact164 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact218 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h450 : Nonempty (sp73) := condition201
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact219 : ¬(Finite (sp43)) :=
  propLogic18 _ _ fact166 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact220 : ¬(Countable (sp43)) :=
  propLogic18 _ _ fact167 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact221 : ¬(FirstCountableTopology (sp43)) :=
  propLogic18 _ _ fact168 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact222 : ¬(SecondCountableTopology (sp43)) :=
  propLogic18 _ _ fact169 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact223 : ¬(BaireSpace (sp43)) :=
  propLogic18 _ _ fact170 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact224 : T0Space (sp43) :=
  propLogic16 _ _ fact171 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact225 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic51 _ _ _ Shared03.fact1633 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(T1Space (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1160 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1149 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : ¬(T2Space (sp18)) :=
  propLogic49 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : TopologyByExample.DSpace (sp18) :=
  propLogic52 _ _ _ Shared03.fact520 Shared01.fact1145 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic52 _ _ _ Shared03.fact537 Shared01.fact1164 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic49 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact530 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact234 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact508 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact507 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : ¬(CompactSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact518 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact238 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact504 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : ¬(PrespectralSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact240 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic51 _ _ _ Shared03.fact1607 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact528 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact538 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(Finite (sp18)) :=
  propLogic49 _ _ _ Shared03.fact523 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : Countable (sp18) :=
  propLogic52 _ _ _ Shared03.fact510 Shared03.fact1617 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact245 : ¬(FirstCountableTopology (sp18)) :=
  propLogic49 _ _ _ Shared03.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(SecondCountableTopology (sp18)) :=
  propLogic49 _ _ _ Shared03.fact531 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(BaireSpace (sp18)) :=
  propLogic49 _ _ _ Shared03.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : T0Space (sp18) :=
  propLogic52 _ _ _ Shared03.fact534 Shared03.fact1635 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : TopologyByExample.TDSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact311 Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact250 : ¬(T1Space (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1165 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact251 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact252 : ¬(T2Space (sp55)) :=
  propLogic53 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact253 : TopologyByExample.DSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact821 Shared03.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact254 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic87 _ _ _ Shared03.fact1169 Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact255 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact256 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic53 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact257 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact530 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact258 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact508 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact259 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact507 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact260 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact261 : ¬(CompactSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact518 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact262 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact504 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact263 : ¬(PrespectralSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact264 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic50 _ _ _ Shared03.fact262 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact265 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact528 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact538 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact267 : ¬(Finite (sp55)) :=
  propLogic53 _ _ _ Shared03.fact523 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact268 : Countable (sp55) :=
  propLogic87 _ _ _ Shared03.fact277 Shared03.fact510 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact269 : ¬(FirstCountableTopology (sp55)) :=
  propLogic53 _ _ _ Shared03.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact270 : ¬(SecondCountableTopology (sp55)) :=
  propLogic53 _ _ _ Shared03.fact531 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact271 : ¬(BaireSpace (sp55)) :=
  propLogic53 _ _ _ Shared03.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact272 : T0Space (sp55) :=
  propLogic87 _ _ _ Shared03.fact310 Shared03.fact534 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact273 : TopologyByExample.TDSpace (sp49) :=
  propLogic87 _ _ _ Shared03.fact1891 Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact274 : T1Space (sp49) :=
  propLogic87 _ _ _ Shared03.fact1297 Shared03.fact512 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact275 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic50 _ _ _ Shared03.fact1896 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact276 : ¬(T2Space (sp49)) :=
  propLogic53 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact277 : TopologyByExample.DSpace (sp49) :=
  propLogic87 _ _ _ Shared03.fact1895 Shared03.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact278 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic87 _ _ _ Shared03.fact1902 Shared03.fact537 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact279 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact280 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic53 _ _ _ Shared03.fact505 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact281 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact530 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact282 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact508 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact283 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact507 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact284 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact285 : ¬(CompactSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact518 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact286 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact504 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact287 : ¬(PrespectralSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact288 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic50 _ _ _ Shared03.fact1894 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact289 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact528 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact538 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact291 : ¬(Finite (sp49)) :=
  propLogic53 _ _ _ Shared03.fact523 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact292 : Countable (sp49) :=
  propLogic87 _ _ _ Shared03.fact1276 Shared03.fact510 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact293 : ¬(FirstCountableTopology (sp49)) :=
  propLogic53 _ _ _ Shared03.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact294 : ¬(SecondCountableTopology (sp49)) :=
  propLogic53 _ _ _ Shared03.fact531 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact295 : ¬(BaireSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact296 : T0Space (sp49) :=
  propLogic87 _ _ _ Shared03.fact1298 Shared03.fact534 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact297 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic18 _ _ fact225 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty (sp18) := by
  have h612 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := condition49
  let : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := h612
  have h611 : Nonempty (sp18) := inferInstance
  exact h611
private theorem fact299 : ¬(T1Space (sp6)) :=
  have _h613 : Nonempty (sp18) := condition298
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact300 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h616 : Nonempty (sp18) := condition298
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact301 : ¬(T2Space (sp6)) :=
  have _h619 : Nonempty (sp18) := condition298
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact302 : TopologyByExample.DSpace (sp6) :=
  propLogic16 _ _ fact229 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact303 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic16 _ _ fact230 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic18 _ _ fact231 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact305 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic18 _ _ fact232 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact306 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic18 _ _ fact233 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact307 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic18 _ _ fact234 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact308 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic18 _ _ fact235 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact309 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic18 _ _ fact236 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact310 : CompactSpace (sp6) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact311 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic18 _ _ fact238 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact312 : ¬(PrespectralSpace (sp6)) :=
  propLogic18 _ _ fact239 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact313 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic18 _ _ fact240 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact314 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic18 _ _ fact241 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h648 : Nonempty (sp18) := condition298
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact316 : ¬(Finite (sp6)) :=
  propLogic18 _ _ fact243 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact317 : Countable (sp6) :=
  propLogic16 _ _ fact244 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact318 : ¬(FirstCountableTopology (sp6)) :=
  propLogic18 _ _ fact245 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact319 : ¬(SecondCountableTopology (sp6)) :=
  propLogic18 _ _ fact246 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact320 : ¬(BaireSpace (sp6)) :=
  propLogic18 _ _ fact247 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact321 : T0Space (sp6) :=
  propLogic16 _ _ fact248 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact322 : TopologyByExample.TDSpace (sp28) :=
  propLogic16 _ _ fact249 («conditional_rule.open-extension-t-d» (X := (sp55)))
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
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact326 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h671 : Nonempty (sp55) := condition324
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact327 : ¬(T2Space (sp28)) :=
  have _h674 : Nonempty (sp55) := condition324
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact328 : TopologyByExample.DSpace (sp28) :=
  propLogic16 _ _ fact253 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact329 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic16 _ _ fact254 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic18 _ _ fact255 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact331 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic18 _ _ fact256 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic18 _ _ fact257 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic18 _ _ fact258 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic18 _ _ fact259 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact335 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic18 _ _ fact260 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact336 : CompactSpace (sp28) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact337 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic18 _ _ fact262 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact338 : ¬(PrespectralSpace (sp28)) :=
  propLogic18 _ _ fact263 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact339 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic18 _ _ fact264 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic18 _ _ fact265 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h703 : Nonempty (sp55) := condition324
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact342 : ¬(Finite (sp28)) :=
  propLogic18 _ _ fact267 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact343 : Countable (sp28) :=
  propLogic16 _ _ fact268 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact344 : ¬(FirstCountableTopology (sp28)) :=
  propLogic18 _ _ fact269 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact345 : ¬(SecondCountableTopology (sp28)) :=
  propLogic18 _ _ fact270 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact346 : ¬(BaireSpace (sp28)) :=
  propLogic18 _ _ fact271 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact347 : T0Space (sp28) :=
  propLogic16 _ _ fact272 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact348 : ¬(T1Space (sp48)) :=
  propLogic50 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic50 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact350 : ¬(T2Space (sp48)) :=
  propLogic53 _ _ _ Shared03.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact351 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic53 _ _ _ Shared03.fact538 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact352 : ¬(BaireSpace (sp48)) :=
  propLogic53 _ _ _ Shared03.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact353 : TopologyByExample.TDSpace (sp46) :=
  propLogic55 _ _ _ Shared02.fact1390 Shared01.fact829 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact354 : ¬(T1Space (sp46)) :=
  propLogic44 _ _ _ Shared01.fact832 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact355 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact817 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact356 : ¬(T2Space (sp46)) :=
  propLogic44 _ _ _ Shared01.fact833 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact357 : TopologyByExample.DSpace (sp46) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared01.fact808 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact358 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic55 _ _ _ Shared02.fact1398 Shared01.fact836 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact359 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact827 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact360 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic44 _ _ _ Shared01.fact785 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact361 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact823 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact362 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact788 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact363 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact798 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact364 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact806 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact365 : ¬(CompactSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact366 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact818 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact367 : ¬(PrespectralSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact803 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact368 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared01.fact801 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact369 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact820 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact370 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact837 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact371 : ¬(Finite (sp46)) :=
  propLogic44 _ _ _ Shared01.fact811 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact372 : Countable (sp46) :=
  propLogic55 _ _ _ Shared03.fact666 Shared01.fact807 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact373 : ¬(FirstCountableTopology (sp46)) :=
  propLogic44 _ _ _ Shared01.fact816 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact374 : ¬(SecondCountableTopology (sp46)) :=
  propLogic44 _ _ _ Shared01.fact825 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact375 : ¬(BaireSpace (sp46)) :=
  propLogic44 _ _ _ Shared01.fact797 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact376 : T0Space (sp46) :=
  propLogic55 _ _ _ Shared03.fact695 Shared01.fact831 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h782 : Nonempty (sp48) := condition378
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact381 : ¬(T2Space (sp23)) :=
  have _h785 : Nonempty (sp48) := condition378
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h788 : Nonempty (sp48) := condition378
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact383 : ¬(BaireSpace (sp23)) :=
  propLogic18 _ _ fact352 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact384 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1335 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact385 : ¬(T1Space (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1338 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact386 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact387 : ¬(T2Space (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1339 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact388 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1329 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact389 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1340 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact390 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1333 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact391 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact392 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact391 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact393 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact394 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact395 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic66 _ _ _ fact392 fact394 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact396 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact397 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic41 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact398 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact399 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact398 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact400 : T25Space TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact399 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact401 : T2Space TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact400 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact402 : T1Space TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact401 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact403 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact404 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic20 _ _ _ fact403 fact396 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact405 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic41 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact406 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact401 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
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
  propLogic41 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact414 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact401 fact408 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact415 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact414 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact416 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact417 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic41 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact401 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact419 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic30 _ _ _ fact418 fact415 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact420 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic41 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact421 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact422 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact423 : ¬(CompactSpace (sp38)) :=
  propLogic41 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact424 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic41 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact425 : ¬(PrespectralSpace (sp38)) :=
  propLogic41 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact426 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1319 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact427 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact428 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic41 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic41 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HalfDisc) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.halfDisc_not_hasCountableDispersionSet
private theorem fact431 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HalfDisc)))
private theorem fact432 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact431 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact433 : ¬(Finite (sp38)) :=
  propLogic41 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact434 : ¬(Countable (sp38)) :=
  propLogic41 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact435 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact436 : FirstCountableTopology (sp38) :=
  propLogic55 _ _ _ fact435 Shared02.fact1330 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact437 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact438 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic73 _ _ fact437 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact439 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact438 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact440 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact439 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact441 : ¬(SecondCountableTopology (sp38)) :=
  propLogic41 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact442 : ¬(BaireSpace (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1318 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : T0Space TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact444 : T0Space (sp38) :=
  propLogic55 _ _ _ fact443 Shared02.fact1336 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : TopologyByExample.TDSpace (sp54) :=
  propLogic55 _ _ _ fact403 Shared03.fact1199 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(T1Space (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1201 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1192 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(T2Space (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1187 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1203 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1198 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic41 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic41 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic41 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic41 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic41 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : ¬(CompactSpace (sp54)) :=
  propLogic41 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic41 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : ¬(PrespectralSpace (sp54)) :=
  propLogic41 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1182 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic41 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic41 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact463 : ¬(Finite (sp54)) :=
  propLogic41 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(Countable (sp54)) :=
  propLogic41 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : FirstCountableTopology (sp54) :=
  propLogic55 _ _ _ fact435 Shared03.fact1191 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : ¬(SecondCountableTopology (sp54)) :=
  propLogic41 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact467 : ¬(BaireSpace (sp54)) :=
  propLogic44 _ _ _ Shared03.fact1179 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : T0Space (sp54) :=
  propLogic55 _ _ _ fact443 Shared03.fact1200 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact469 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic44 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : ¬(T1Space (sp19)) :=
  propLogic44 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(T2Space (sp19)) :=
  propLogic44 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact474 : TopologyByExample.DSpace (sp72) :=
  propLogic43 _ _ _ fact473 Shared03.fact1064 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact475 : TopologyByExample.DSpace (sp19) :=
  propLogic55 _ _ _ fact474 Shared03.fact208 («conditional_rule.sum-d-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic44 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic44 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact478 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic44 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic44 _ _ _ Shared02.fact380 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic44 _ _ _ Shared02.fact319 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic44 _ _ _ Shared02.fact323 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition482 : Nonempty TopologyByExample.HalfDisc := by
  have h976 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h976
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition483 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h978 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h978
private theorem fact484 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  have _h977 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h979 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic41 _ _ _ fact419 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact485 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic41 _ _ _ fact484 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(CompactSpace (sp72)) :=
  have _h984 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h985 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic41 _ _ _ fact422 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact487 : ¬(CompactSpace (sp19)) :=
  propLogic41 _ _ _ fact486 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(LocallyCompactSpace (sp72)) :=
  have _h990 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h991 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic122 _ _ _ fact415 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact489 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic41 _ _ _ fact488 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(PrespectralSpace (sp72)) :=
  have _h996 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h997 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic41 _ _ _ fact411 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact491 : ¬(PrespectralSpace (sp19)) :=
  propLogic41 _ _ _ fact490 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : ¬(TopologyByExample.CoherentSpace (sp72)) :=
  have _h1002 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h1003 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic95 _ _ _ _ _ Shared03.fact938 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact493 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic41 _ _ _ fact492 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  have _h1008 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h1009 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact956 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic41 _ _ _ fact494 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact1073 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : ¬(Finite (sp19)) :=
  propLogic44 _ _ _ Shared02.fact361 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : ¬(Countable (sp72)) :=
  have _h1018 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h1019 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact945 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact499 : ¬(Countable (sp19)) :=
  propLogic41 _ _ _ fact498 («conditional_rule.sum-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : FirstCountableTopology (sp72) :=
  propLogic43 _ _ _ fact435 Shared03.fact951 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact501 : FirstCountableTopology (sp19) :=
  propLogic55 _ _ _ fact500 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(SecondCountableTopology (sp72)) :=
  have _h1028 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ fact440 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact503 : ¬(SecondCountableTopology (sp19)) :=
  propLogic41 _ _ _ fact502 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : ¬(BaireSpace (sp19)) :=
  propLogic44 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact505 : T0Space (sp72) :=
  propLogic43 _ _ _ fact443 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact506 : T0Space (sp19) :=
  propLogic55 _ _ _ fact505 Shared03.fact243 («conditional_rule.sum-t0» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact507 : TopologyByExample.TDSpace (sp45) :=
  propLogic52 _ _ _ fact403 Shared03.fact1045 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : ¬(T1Space (sp45)) :=
  propLogic51 _ _ _ Shared03.fact1047 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic51 _ _ _ Shared03.fact1037 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : ¬(T2Space (sp45)) :=
  propLogic51 _ _ _ Shared03.fact1049 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : TopologyByExample.DSpace (sp45) :=
  propLogic52 _ _ _ fact473 Shared03.fact1029 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic51 _ _ _ Shared03.fact1050 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic51 _ _ _ Shared03.fact1043 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic49 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic49 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact516 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic49 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact517 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic49 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact518 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic49 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact519 : ¬(CompactSpace (sp45)) :=
  propLogic49 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact520 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic49 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact521 : ¬(PrespectralSpace (sp45)) :=
  propLogic49 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact522 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic51 _ _ _ Shared03.fact1024 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact523 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic49 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact524 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic49 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact525 : ¬(Finite (sp45)) :=
  propLogic49 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact526 : ¬(Countable (sp45)) :=
  propLogic49 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact527 : FirstCountableTopology (sp45) :=
  propLogic52 _ _ _ fact435 Shared03.fact1034 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact528 : ¬(SecondCountableTopology (sp45)) :=
  propLogic49 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact529 : ¬(BaireSpace (sp45)) :=
  propLogic51 _ _ _ Shared03.fact1022 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact530 : T0Space (sp45) :=
  propLogic52 _ _ _ fact443 Shared03.fact1046 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact531 : TopologyByExample.TDSpace (sp57) :=
  propLogic52 _ _ _ fact403 Shared00.fact884 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact532 : T1Space (sp57) :=
  propLogic52 _ _ _ fact402 Shared00.fact1051 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic51 _ _ _ Shared00.fact1049 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(T2Space (sp57)) :=
  propLogic51 _ _ _ Shared00.fact1052 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : TopologyByExample.DSpace (sp57) :=
  propLogic52 _ _ _ fact473 Shared00.fact868 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic51 _ _ _ Shared00.fact890 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic51 _ _ _ Shared00.fact882 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic49 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic49 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic49 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic49 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic49 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : ¬(CompactSpace (sp57)) :=
  propLogic49 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact544 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic49 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact545 : ¬(PrespectralSpace (sp57)) :=
  propLogic49 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic51 _ _ _ Shared00.fact864 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic49 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic49 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact549 : ¬(Finite (sp57)) :=
  propLogic49 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact550 : ¬(Countable (sp57)) :=
  propLogic49 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact551 : FirstCountableTopology (sp57) :=
  propLogic52 _ _ _ fact435 Shared00.fact872 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : ¬(SecondCountableTopology (sp57)) :=
  propLogic49 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact553 : ¬(BaireSpace (sp57)) :=
  propLogic51 _ _ _ Shared00.fact860 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact554 : T0Space (sp57) :=
  propLogic52 _ _ _ fact443 Shared00.fact886 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact555 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic18 _ _ fact384 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition556 : Nonempty (sp38) := by
  have h1137 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h1137
  have h1136 : Nonempty (sp38) := inferInstance
  exact h1136
private theorem fact557 : ¬(T1Space (sp15)) :=
  have _h1138 : Nonempty (sp38) := condition556
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact558 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h1141 : Nonempty (sp38) := condition556
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact559 : ¬(T2Space (sp15)) :=
  have _h1144 : Nonempty (sp38) := condition556
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact560 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic18 _ _ fact388 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact561 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic18 _ _ fact389 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact562 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic18 _ _ fact390 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact563 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic18 _ _ fact397 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact564 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic18 _ _ fact405 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact565 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic18 _ _ fact413 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic18 _ _ fact417 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact567 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic18 _ _ fact420 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact568 : CompactSpace (sp15) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact569 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic18 _ _ fact424 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact570 : ¬(PrespectralSpace (sp15)) :=
  propLogic18 _ _ fact425 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact571 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic18 _ _ fact426 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact572 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic18 _ _ fact428 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact573 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h1173 : Nonempty (sp38) := condition556
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact574 : ¬(Finite (sp15)) :=
  propLogic18 _ _ fact433 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact575 : ¬(Countable (sp15)) :=
  propLogic18 _ _ fact434 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact576 : FirstCountableTopology (sp15) :=
  propLogic16 _ _ fact436 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact577 : ¬(SecondCountableTopology (sp15)) :=
  propLogic18 _ _ fact441 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact578 : ¬(BaireSpace (sp15)) :=
  propLogic18 _ _ fact442 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact579 : T0Space (sp15) :=
  propLogic16 _ _ fact444 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact580 : TopologyByExample.TDSpace (sp27) :=
  propLogic16 _ _ fact445 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition581 : Nonempty (sp54) := by
  have h1191 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h1191
  have h1190 : Nonempty (sp54) := inferInstance
  exact h1190
private theorem fact582 : ¬(T1Space (sp27)) :=
  have _h1192 : Nonempty (sp54) := condition581
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact583 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h1195 : Nonempty (sp54) := condition581
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact584 : ¬(T2Space (sp27)) :=
  have _h1198 : Nonempty (sp54) := condition581
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact585 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic18 _ _ fact449 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact586 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic18 _ _ fact450 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact587 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic18 _ _ fact451 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact588 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic18 _ _ fact452 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact589 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic18 _ _ fact453 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact590 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic18 _ _ fact454 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact591 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic18 _ _ fact455 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact592 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic18 _ _ fact456 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact593 : CompactSpace (sp27) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact594 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic18 _ _ fact458 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact595 : ¬(PrespectralSpace (sp27)) :=
  propLogic18 _ _ fact459 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact596 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic18 _ _ fact460 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact597 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic18 _ _ fact461 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact598 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h1227 : Nonempty (sp54) := condition581
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact599 : ¬(Finite (sp27)) :=
  propLogic18 _ _ fact463 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact600 : ¬(Countable (sp27)) :=
  propLogic18 _ _ fact464 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact601 : FirstCountableTopology (sp27) :=
  propLogic16 _ _ fact465 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact602 : ¬(SecondCountableTopology (sp27)) :=
  propLogic18 _ _ fact466 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact603 : ¬(BaireSpace (sp27)) :=
  propLogic18 _ _ fact467 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact604 : T0Space (sp27) :=
  propLogic16 _ _ fact468 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact605 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic18 _ _ fact469 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition606 : Nonempty (sp72) := by
  have h1246 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h1246
  have h1247 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1247
  have h1245 : Nonempty (sp72) := inferInstance
  exact h1245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition607 : Nonempty (sp19) := by
  have h1248 : Nonempty (sp72) := condition606
  let : Nonempty (sp72) := h1248
  have h1244 : Nonempty (sp19) := inferInstance
  exact h1244
private theorem fact608 : ¬(T1Space (sp7)) :=
  have _h1249 : Nonempty (sp19) := condition607
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact609 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1252 : Nonempty (sp19) := condition607
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact610 : ¬(T2Space (sp7)) :=
  have _h1255 : Nonempty (sp19) := condition607
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact611 : TopologyByExample.DSpace (sp7) :=
  propLogic16 _ _ fact475 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact612 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic18 _ _ fact476 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact613 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic18 _ _ fact477 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact614 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic18 _ _ fact478 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact615 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic18 _ _ fact479 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact616 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic18 _ _ fact480 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact617 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic18 _ _ fact481 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact618 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic18 _ _ fact485 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact619 : CompactSpace (sp7) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact620 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic18 _ _ fact489 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact621 : ¬(PrespectralSpace (sp7)) :=
  propLogic18 _ _ fact491 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact622 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic18 _ _ fact493 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact623 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic18 _ _ fact495 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact624 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1284 : Nonempty (sp19) := condition607
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact625 : ¬(Finite (sp7)) :=
  propLogic18 _ _ fact497 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact626 : ¬(Countable (sp7)) :=
  propLogic18 _ _ fact499 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact627 : FirstCountableTopology (sp7) :=
  propLogic16 _ _ fact501 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact628 : ¬(SecondCountableTopology (sp7)) :=
  propLogic18 _ _ fact503 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact629 : ¬(BaireSpace (sp7)) :=
  propLogic18 _ _ fact504 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact630 : T0Space (sp7) :=
  propLogic16 _ _ fact506 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact631 : TopologyByExample.TDSpace (sp31) :=
  propLogic16 _ _ fact531 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition632 : Nonempty (sp57) := by
  have h1302 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h1302
  have h1301 : Nonempty (sp57) := inferInstance
  exact h1301
private theorem fact633 : ¬(T1Space (sp31)) :=
  have _h1303 : Nonempty (sp57) := condition632
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact634 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1306 : Nonempty (sp57) := condition632
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact635 : ¬(T2Space (sp31)) :=
  have _h1309 : Nonempty (sp57) := condition632
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact636 : TopologyByExample.DSpace (sp31) :=
  propLogic16 _ _ fact535 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact637 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic18 _ _ fact536 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact638 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic18 _ _ fact537 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact639 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic18 _ _ fact538 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact640 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic18 _ _ fact539 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact641 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic18 _ _ fact540 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact642 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic18 _ _ fact541 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact643 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic18 _ _ fact542 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact644 : CompactSpace (sp31) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact645 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic18 _ _ fact544 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact646 : ¬(PrespectralSpace (sp31)) :=
  propLogic18 _ _ fact545 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact647 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic18 _ _ fact546 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact648 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic18 _ _ fact547 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact649 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1338 : Nonempty (sp57) := condition632
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact650 : ¬(Finite (sp31)) :=
  propLogic18 _ _ fact549 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact651 : ¬(Countable (sp31)) :=
  propLogic18 _ _ fact550 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact652 : FirstCountableTopology (sp31) :=
  propLogic16 _ _ fact551 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact653 : ¬(SecondCountableTopology (sp31)) :=
  propLogic18 _ _ fact552 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact654 : ¬(BaireSpace (sp31)) :=
  propLogic18 _ _ fact553 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact655 : T0Space (sp31) :=
  propLogic16 _ _ fact554 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact656 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic44 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(T1Space (sp17)) :=
  propLogic44 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic44 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : ¬(T2Space (sp17)) :=
  propLogic44 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : TopologyByExample.DSpace (sp70) :=
  propLogic43 _ _ _ Shared02.fact626 Shared03.fact1064 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact661 : TopologyByExample.DSpace (sp17) :=
  propLogic55 _ _ _ fact660 Shared03.fact208 («conditional_rule.sum-d-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic44 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic44 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic44 _ _ _ Shared02.fact310 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic44 _ _ _ Shared02.fact380 («conditional_rule.sum-scott» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic44 _ _ _ Shared02.fact319 («conditional_rule.sum-b-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic44 _ _ _ Shared02.fact323 («conditional_rule.sum-c-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic43 _ _ _ Shared02.fact625 Shared03.fact943 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact669 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic55 _ _ _ fact668 Shared03.fact199 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : CompactSpace (sp70) :=
  propLogic43 _ _ _ Shared02.fact614 Shared03.fact940 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact671 : CompactSpace (sp17) :=
  propLogic55 _ _ _ fact670 Shared02.fact331 («conditional_rule.sum-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : LocallyCompactSpace (sp70) :=
  propLogic43 _ _ _ Shared02.fact624 Shared03.fact933 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact673 : LocallyCompactSpace (sp17) :=
  propLogic55 _ _ _ fact672 Shared01.fact1062 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition674 : Nonempty TopologyByExample.Helly.Space := by
  have h1390 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1390
private theorem fact675 : ¬(PrespectralSpace (sp70)) :=
  have _h1391 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h1392 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic41 _ _ _ Shared02.fact620 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact676 : ¬(PrespectralSpace (sp17)) :=
  propLogic41 _ _ _ fact675 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact677 : ¬(TopologyByExample.CoherentSpace (sp70)) :=
  have _h1397 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h1398 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic95 _ _ _ _ _ Shared03.fact938 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact678 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic41 _ _ _ fact677 («conditional_rule.sum-coherent» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact679 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  have _h1403 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h1404 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact956 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact680 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic41 _ _ _ fact679 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact681 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic44 _ _ _ Shared01.fact1073 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : ¬(Finite (sp17)) :=
  propLogic44 _ _ _ Shared02.fact361 («conditional_rule.sum-finite» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact683 : ¬(Countable (sp70)) :=
  have _h1413 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h1414 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact945 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact684 : ¬(Countable (sp17)) :=
  propLogic41 _ _ _ fact683 («conditional_rule.sum-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact685 : FirstCountableTopology (sp70) :=
  propLogic43 _ _ _ Shared02.fact630 Shared03.fact951 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact686 : FirstCountableTopology (sp17) :=
  propLogic55 _ _ _ fact685 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : ¬(SecondCountableTopology (sp70)) :=
  have _h1423 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ Shared02.fact628 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact688 : ¬(SecondCountableTopology (sp17)) :=
  propLogic41 _ _ _ fact687 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact689 : ¬(BaireSpace (sp17)) :=
  propLogic44 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact690 : T0Space (sp70) :=
  propLogic43 _ _ _ Shared02.fact616 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact691 : T0Space (sp17) :=
  propLogic55 _ _ _ fact690 Shared03.fact243 («conditional_rule.sum-t0» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact692 : TopologyByExample.TDSpace (sp44) :=
  propLogic52 _ _ _ Shared02.fact611 Shared03.fact1045 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact693 : ¬(T1Space (sp44)) :=
  propLogic51 _ _ _ Shared03.fact1047 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact694 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact1037 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact695 : ¬(T2Space (sp44)) :=
  propLogic51 _ _ _ Shared03.fact1049 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact696 : TopologyByExample.DSpace (sp44) :=
  propLogic52 _ _ _ Shared02.fact626 Shared03.fact1029 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact697 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact1050 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact698 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact1043 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact699 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic49 _ _ _ Shared02.fact610 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact700 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact633 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact701 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact613 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact702 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact612 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact703 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic52 _ _ _ Shared02.fact625 Shared03.fact1027 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact704 : CompactSpace (sp44) :=
  propLogic52 _ _ _ Shared02.fact614 Shared03.fact1026 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact705 : LocallyCompactSpace (sp44) :=
  propLogic52 _ _ _ Shared02.fact624 Shared03.fact1038 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact706 : ¬(PrespectralSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact620 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact707 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact1024 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact708 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact632 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact709 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic49 _ _ _ Shared02.fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact710 : ¬(Finite (sp44)) :=
  propLogic49 _ _ _ Shared02.fact629 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact711 : ¬(Countable (sp44)) :=
  propLogic49 _ _ _ Shared02.fact608 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact712 : FirstCountableTopology (sp44) :=
  propLogic52 _ _ _ Shared02.fact630 Shared03.fact1034 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact713 : ¬(SecondCountableTopology (sp44)) :=
  propLogic49 _ _ _ Shared02.fact628 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact714 : ¬(BaireSpace (sp44)) :=
  propLogic51 _ _ _ Shared03.fact1022 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact715 : T0Space (sp44) :=
  propLogic52 _ _ _ Shared02.fact616 Shared03.fact1046 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact1049 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact717 : ¬(T2Space (sp52)) :=
  propLogic51 _ _ _ Shared00.fact1052 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact718 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact890 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact719 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact882 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact720 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic49 _ _ _ Shared02.fact610 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact721 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic49 _ _ _ Shared02.fact633 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact722 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic49 _ _ _ Shared02.fact613 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact723 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic49 _ _ _ Shared02.fact612 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact724 : LocallyCompactSpace (sp52) :=
  propLogic52 _ _ _ Shared02.fact624 Shared00.fact1050 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact725 : ¬(PrespectralSpace (sp52)) :=
  propLogic49 _ _ _ Shared02.fact620 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact726 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact864 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact727 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic49 _ _ _ Shared02.fact632 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact728 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic49 _ _ _ Shared02.fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact729 : ¬(Finite (sp52)) :=
  propLogic49 _ _ _ Shared02.fact629 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact730 : ¬(BaireSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact860 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact731 : ¬(TopologyByExample.TDSpace (sp77)) :=
  propLogic53 _ _ _ Shared03.fact1761 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact732 : ¬(T1Space (sp77)) :=
  propLogic53 _ _ _ Shared02.fact1337 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact733 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic53 _ _ _ Shared01.fact1292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact734 : ¬(T2Space (sp77)) :=
  propLogic53 _ _ _ Shared01.fact1297 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact735 : ¬(TopologyByExample.DSpace (sp77)) :=
  propLogic53 _ _ _ Shared03.fact811 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact736 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic53 _ _ _ Shared03.fact1474 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact737 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic53 _ _ _ Shared03.fact1469 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact738 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic50 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact739 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic50 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact740 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic50 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact741 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic50 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact742 : ¬(TopologyByExample.CoreCompactSpace (sp77)) :=
  propLogic50 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact743 : ¬(CompactSpace (sp77)) :=
  propLogic50 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact744 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic50 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact745 : ¬(PrespectralSpace (sp77)) :=
  propLogic50 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact746 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic9 _ _ fact406 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact747 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic87 _ _ _ fact746 Shared03.fact1454 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact748 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic50 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact749 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic50 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact750 : ¬(Finite (sp77)) :=
  propLogic50 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact751 : ¬(Countable (sp77)) :=
  propLogic50 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact752 : FirstCountableTopology (sp77) :=
  propLogic87 _ _ _ fact435 Shared03.fact1461 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact753 : ¬(SecondCountableTopology (sp77)) :=
  propLogic50 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact754 : ¬(BaireSpace (sp77)) :=
  propLogic53 _ _ _ Shared03.fact1468 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact755 : T0Space (sp77) :=
  propLogic87 _ _ _ fact443 Shared03.fact831 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact756 : TopologyByExample.TDSpace (sp78) :=
  propLogic87 _ _ _ fact403 Shared03.fact90 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact757 : ¬(T1Space (sp78)) :=
  propLogic53 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact758 : ¬(TopologyByExample.KCSpace (sp78)) :=
  propLogic53 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact759 : ¬(T2Space (sp78)) :=
  propLogic53 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact760 : ¬(TopologyByExample.DSpace (sp78)) :=
  propLogic53 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact761 : ¬(TopologyByExample.WellFilteredSpace (sp78)) :=
  propLogic53 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact762 : ¬(TopologyByExample.SoberSpace (sp78)) :=
  propLogic53 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact763 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic50 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact764 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  propLogic50 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact765 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic50 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact766 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic50 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact767 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  propLogic50 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact768 : ¬(CompactSpace (sp78)) :=
  propLogic50 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact769 : ¬(LocallyCompactSpace (sp78)) :=
  propLogic50 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact770 : ¬(PrespectralSpace (sp78)) :=
  propLogic50 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact771 : TopologyByExample.CoherentSpace (sp78) :=
  propLogic87 _ _ _ fact746 Shared03.fact603 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact772 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic50 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact773 : ¬(ZeroDimensionalSpace (sp78)) :=
  propLogic50 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact774 : ¬(Finite (sp78)) :=
  propLogic50 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact775 : ¬(Countable (sp78)) :=
  propLogic50 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact776 : FirstCountableTopology (sp78) :=
  propLogic87 _ _ _ fact435 Shared03.fact68 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact777 : ¬(SecondCountableTopology (sp78)) :=
  propLogic50 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact778 : ¬(BaireSpace (sp78)) :=
  propLogic53 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact779 : T0Space (sp78) :=
  propLogic87 _ _ _ fact443 Shared03.fact89 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic51 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : ¬(T1Space (sp61)) :=
  propLogic51 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic51 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : ¬(T2Space (sp61)) :=
  propLogic51 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : TopologyByExample.DSpace (sp61) :=
  propLogic52 _ _ _ fact473 Shared03.fact208 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic51 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic51 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic49 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic49 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic49 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic49 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic49 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : ¬(CompactSpace (sp61)) :=
  propLogic49 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact793 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic49 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : ¬(PrespectralSpace (sp61)) :=
  propLogic49 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact795 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic52 _ _ _ fact746 Shared01.fact1043 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact796 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic49 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact797 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic49 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : ¬(Finite (sp61)) :=
  propLogic49 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : ¬(Countable (sp61)) :=
  propLogic49 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : FirstCountableTopology (sp61) :=
  propLogic52 _ _ _ fact435 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : ¬(SecondCountableTopology (sp61)) :=
  propLogic49 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(BaireSpace (sp61)) :=
  propLogic51 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : T0Space (sp61) :=
  propLogic52 _ _ _ fact443 Shared03.fact243 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : TopologyByExample.TDSpace (sp65) :=
  propLogic87 _ _ _ fact403 Shared00.fact820 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact805 : ¬(T1Space (sp65)) :=
  propLogic53 _ _ _ Shared00.fact822 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic53 _ _ _ Shared00.fact813 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact807 : ¬(T2Space (sp65)) :=
  propLogic53 _ _ _ Shared00.fact823 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact808 : TopologyByExample.DSpace (sp65) :=
  propLogic87 _ _ _ fact473 Shared00.fact810 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact809 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic53 _ _ _ Shared00.fact824 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact810 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic53 _ _ _ Shared00.fact818 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact811 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic50 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact812 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic50 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact813 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic50 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact814 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic50 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact815 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic50 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact816 : ¬(CompactSpace (sp65)) :=
  propLogic50 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact817 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic50 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact818 : ¬(PrespectralSpace (sp65)) :=
  propLogic50 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact819 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic87 _ _ _ fact746 Shared00.fact806 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact820 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic50 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact821 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic50 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact822 : ¬(Finite (sp65)) :=
  propLogic50 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact823 : ¬(Countable (sp65)) :=
  propLogic50 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact824 : FirstCountableTopology (sp65) :=
  propLogic87 _ _ _ fact435 Shared00.fact812 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact825 : ¬(SecondCountableTopology (sp65)) :=
  propLogic50 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact826 : ¬(BaireSpace (sp65)) :=
  propLogic53 _ _ _ Shared00.fact803 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact827 : T0Space (sp65) :=
  propLogic87 _ _ _ fact443 Shared00.fact821 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact828 : TopologyByExample.TDSpace (sp84) :=
  propLogic55 _ _ _ fact403 Shared03.fact1044 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : T1Space (sp84) :=
  propLogic55 _ _ _ fact402 Shared03.fact205 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : ¬(TopologyByExample.KCSpace (sp84)) :=
  propLogic44 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : ¬(T2Space (sp84)) :=
  propLogic44 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : TopologyByExample.DSpace (sp84) :=
  propLogic55 _ _ _ fact473 Shared03.fact206 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : ¬(TopologyByExample.WellFilteredSpace (sp84)) :=
  propLogic44 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(TopologyByExample.SoberSpace (sp84)) :=
  propLogic44 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : ¬(AlexandrovDiscrete (sp84)) :=
  propLogic44 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : ¬(TopologyByExample.ScottTopologySpace (sp84)) :=
  propLogic44 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : ¬(TopologyByExample.BSpace (sp84)) :=
  propLogic44 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : ¬(TopologyByExample.CSpace (sp84)) :=
  propLogic44 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : ¬(TopologyByExample.CoreCompactSpace (sp84)) :=
  propLogic41 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : ¬(CompactSpace (sp84)) :=
  propLogic41 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact841 : ¬(LocallyCompactSpace (sp84)) :=
  propLogic41 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : ¬(PrespectralSpace (sp84)) :=
  propLogic41 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : TopologyByExample.CoherentSpace (sp84) :=
  propLogic55 _ _ _ fact746 Shared02.fact422 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : ¬(TopologicalSpace.NoetherianSpace (sp84)) :=
  propLogic41 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : ¬(ZeroDimensionalSpace (sp84)) :=
  propLogic44 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : ¬(Finite (sp84)) :=
  propLogic44 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact847 : ¬(Countable (sp84)) :=
  propLogic41 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact848 : FirstCountableTopology (sp84) :=
  propLogic55 _ _ _ fact435 Shared03.fact214 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact849 : ¬(SecondCountableTopology (sp84)) :=
  propLogic41 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact850 : ¬(BaireSpace (sp84)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact851 : T0Space (sp84) :=
  propLogic55 _ _ _ fact443 Shared03.fact241 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact852 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic18 _ _ fact731 («conditional_rule.open-extension-t-d» (X := (sp77)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition853 : Nonempty (sp77) := by
  have h1756 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h1756
  have h1755 : Nonempty (sp77) := inferInstance
  exact h1755
private theorem fact854 : ¬(T1Space (sp53)) :=
  have _h1757 : Nonempty (sp77) := condition853
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp77)))
private theorem fact855 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1760 : Nonempty (sp77) := condition853
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp77)))
private theorem fact856 : ¬(T2Space (sp53)) :=
  have _h1763 : Nonempty (sp77) := condition853
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp77)))
private theorem fact857 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic18 _ _ fact735 («conditional_rule.open-extension-d-space» (X := (sp77)))
private theorem fact858 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic18 _ _ fact736 («conditional_rule.open-extension-well-filtered» (X := (sp77)))
private theorem fact859 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic18 _ _ fact737 («conditional_rule.open-extension-sober» (X := (sp77)))
private theorem fact860 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic18 _ _ fact738 («conditional_rule.open-extension-alexandrov» (X := (sp77)))
private theorem fact861 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic18 _ _ fact739 («conditional_rule.open-extension-scott» (X := (sp77)))
private theorem fact862 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic18 _ _ fact740 («conditional_rule.open-extension-b-space» (X := (sp77)))
private theorem fact863 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic18 _ _ fact741 («conditional_rule.open-extension-c-space» (X := (sp77)))
private theorem fact864 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic18 _ _ fact742 («conditional_rule.open-extension-core-compact» (X := (sp77)))
private theorem fact865 : CompactSpace (sp53) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp77)))
private theorem fact866 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic18 _ _ fact744 («conditional_rule.open-extension-locally-compact» (X := (sp77)))
private theorem fact867 : ¬(PrespectralSpace (sp53)) :=
  propLogic18 _ _ fact745 («conditional_rule.open-extension-compact-open-basis» (X := (sp77)))
private theorem fact868 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic16 _ _ fact747 («conditional_rule.open-extension-coherent» (X := (sp77)))
private theorem fact869 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic18 _ _ fact748 («conditional_rule.open-extension-noetherian» (X := (sp77)))
private theorem fact870 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1792 : Nonempty (sp77) := condition853
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact871 : ¬(Finite (sp53)) :=
  propLogic18 _ _ fact750 («conditional_rule.open-extension-finite» (X := (sp77)))
private theorem fact872 : ¬(Countable (sp53)) :=
  propLogic18 _ _ fact751 («conditional_rule.open-extension-countable» (X := (sp77)))
private theorem fact873 : FirstCountableTopology (sp53) :=
  propLogic16 _ _ fact752 («conditional_rule.open-extension-first-countable» (X := (sp77)))
private theorem fact874 : ¬(SecondCountableTopology (sp53)) :=
  propLogic18 _ _ fact753 («conditional_rule.open-extension-second-countable» (X := (sp77)))
private theorem fact875 : ¬(BaireSpace (sp53)) :=
  propLogic18 _ _ fact754 («conditional_rule.open-extension-baire» (X := (sp77)))
private theorem fact876 : T0Space (sp53) :=
  propLogic16 _ _ fact755 («conditional_rule.open-extension-t0» (X := (sp77)))
private theorem fact877 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic18 _ _ fact780 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition878 : Nonempty (sp61) := by
  have h1810 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h1810
  have h1809 : Nonempty (sp61) := inferInstance
  exact h1809
private theorem fact879 : ¬(T1Space (sp35)) :=
  have _h1811 : Nonempty (sp61) := condition878
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1814 : Nonempty (sp61) := condition878
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact881 : ¬(T2Space (sp35)) :=
  have _h1817 : Nonempty (sp61) := condition878
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact882 : TopologyByExample.DSpace (sp35) :=
  propLogic16 _ _ fact784 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact883 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic18 _ _ fact785 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact884 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic18 _ _ fact786 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact885 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic18 _ _ fact787 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic18 _ _ fact788 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic18 _ _ fact789 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic18 _ _ fact790 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact889 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic18 _ _ fact791 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact890 : CompactSpace (sp35) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact891 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic18 _ _ fact793 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact892 : ¬(PrespectralSpace (sp35)) :=
  propLogic18 _ _ fact794 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact893 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic16 _ _ fact795 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact894 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic18 _ _ fact796 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact895 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1846 : Nonempty (sp61) := condition878
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact896 : ¬(Finite (sp35)) :=
  propLogic18 _ _ fact798 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact897 : ¬(Countable (sp35)) :=
  propLogic18 _ _ fact799 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact898 : FirstCountableTopology (sp35) :=
  propLogic16 _ _ fact800 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact899 : ¬(SecondCountableTopology (sp35)) :=
  propLogic18 _ _ fact801 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact900 : ¬(BaireSpace (sp35)) :=
  propLogic18 _ _ fact802 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact901 : T0Space (sp35) :=
  propLogic16 _ _ fact803 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact902 : TopologyByExample.TDSpace (sp66) :=
  propLogic16 _ _ fact828 («conditional_rule.open-extension-t-d» (X := (sp84)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition903 : Nonempty (sp84) := by
  have h1864 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h1864
  have h1863 : Nonempty (sp84) := inferInstance
  exact h1863
private theorem fact904 : ¬(T1Space (sp66)) :=
  have _h1865 : Nonempty (sp84) := condition903
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp84)))
private theorem fact905 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1868 : Nonempty (sp84) := condition903
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp84)))
private theorem fact906 : ¬(T2Space (sp66)) :=
  have _h1871 : Nonempty (sp84) := condition903
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp84)))
private theorem fact907 : TopologyByExample.DSpace (sp66) :=
  propLogic16 _ _ fact832 («conditional_rule.open-extension-d-space» (X := (sp84)))
private theorem fact908 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic18 _ _ fact833 («conditional_rule.open-extension-well-filtered» (X := (sp84)))
private theorem fact909 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic18 _ _ fact834 («conditional_rule.open-extension-sober» (X := (sp84)))
private theorem fact910 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic18 _ _ fact835 («conditional_rule.open-extension-alexandrov» (X := (sp84)))
private theorem fact911 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic18 _ _ fact836 («conditional_rule.open-extension-scott» (X := (sp84)))
private theorem fact912 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic18 _ _ fact837 («conditional_rule.open-extension-b-space» (X := (sp84)))
private theorem fact913 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic18 _ _ fact838 («conditional_rule.open-extension-c-space» (X := (sp84)))
private theorem fact914 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic18 _ _ fact839 («conditional_rule.open-extension-core-compact» (X := (sp84)))
private theorem fact915 : CompactSpace (sp66) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp84)))
private theorem fact916 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic18 _ _ fact841 («conditional_rule.open-extension-locally-compact» (X := (sp84)))
private theorem fact917 : ¬(PrespectralSpace (sp66)) :=
  propLogic18 _ _ fact842 («conditional_rule.open-extension-compact-open-basis» (X := (sp84)))
private theorem fact918 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic16 _ _ fact843 («conditional_rule.open-extension-coherent» (X := (sp84)))
private theorem fact919 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic18 _ _ fact844 («conditional_rule.open-extension-noetherian» (X := (sp84)))
private theorem fact920 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1900 : Nonempty (sp84) := condition903
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp84)))
private theorem fact921 : ¬(Finite (sp66)) :=
  propLogic18 _ _ fact846 («conditional_rule.open-extension-finite» (X := (sp84)))
private theorem fact922 : ¬(Countable (sp66)) :=
  propLogic18 _ _ fact847 («conditional_rule.open-extension-countable» (X := (sp84)))
private theorem fact923 : FirstCountableTopology (sp66) :=
  propLogic16 _ _ fact848 («conditional_rule.open-extension-first-countable» (X := (sp84)))
private theorem fact924 : ¬(SecondCountableTopology (sp66)) :=
  propLogic18 _ _ fact849 («conditional_rule.open-extension-second-countable» (X := (sp84)))
private theorem fact925 : ¬(BaireSpace (sp66)) :=
  propLogic18 _ _ fact850 («conditional_rule.open-extension-baire» (X := (sp84)))
private theorem fact926 : T0Space (sp66) :=
  propLogic16 _ _ fact851 («conditional_rule.open-extension-t0» (X := (sp84)))
private theorem fact927 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic51 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact928 : ¬(T1Space (sp58)) :=
  propLogic51 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact929 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact930 : ¬(T2Space (sp58)) :=
  propLogic51 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact931 : TopologyByExample.DSpace (sp58) :=
  propLogic52 _ _ _ Shared02.fact626 Shared03.fact208 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact932 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic51 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact933 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic51 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact934 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic49 _ _ _ Shared02.fact610 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact935 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact633 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact936 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact613 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact937 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact612 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact938 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic52 _ _ _ Shared02.fact625 Shared03.fact199 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact939 : CompactSpace (sp58) :=
  propLogic52 _ _ _ Shared02.fact614 Shared02.fact331 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact940 : LocallyCompactSpace (sp58) :=
  propLogic52 _ _ _ Shared02.fact624 Shared01.fact1062 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact941 : ¬(PrespectralSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact620 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact942 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ Shared02.fact615 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact943 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic52 _ _ _ fact942 Shared01.fact1043 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact944 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact632 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact945 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic49 _ _ _ Shared02.fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact946 : ¬(Finite (sp58)) :=
  propLogic49 _ _ _ Shared02.fact629 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact947 : ¬(Countable (sp58)) :=
  propLogic49 _ _ _ Shared02.fact608 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact948 : FirstCountableTopology (sp58) :=
  propLogic52 _ _ _ Shared02.fact630 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact949 : ¬(SecondCountableTopology (sp58)) :=
  propLogic49 _ _ _ Shared02.fact628 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact950 : ¬(BaireSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact951 : T0Space (sp58) :=
  propLogic52 _ _ _ Shared02.fact616 Shared03.fact243 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact952 : TopologyByExample.TDSpace (sp83) :=
  propLogic55 _ _ _ Shared02.fact611 Shared03.fact1044 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact953 : T1Space (sp83) :=
  propLogic55 _ _ _ Shared02.fact604 Shared03.fact205 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact954 : ¬(TopologyByExample.KCSpace (sp83)) :=
  propLogic44 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact955 : ¬(T2Space (sp83)) :=
  propLogic44 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact956 : TopologyByExample.DSpace (sp83) :=
  propLogic55 _ _ _ Shared02.fact626 Shared03.fact206 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact957 : ¬(TopologyByExample.WellFilteredSpace (sp83)) :=
  propLogic44 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact958 : ¬(TopologyByExample.SoberSpace (sp83)) :=
  propLogic44 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact959 : ¬(AlexandrovDiscrete (sp83)) :=
  propLogic44 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact960 : ¬(TopologyByExample.ScottTopologySpace (sp83)) :=
  propLogic44 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact961 : ¬(TopologyByExample.BSpace (sp83)) :=
  propLogic44 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact962 : ¬(TopologyByExample.CSpace (sp83)) :=
  propLogic44 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact963 : TopologyByExample.CoreCompactSpace (sp83) :=
  propLogic55 _ _ _ Shared02.fact625 Shared03.fact194 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact964 : CompactSpace (sp83) :=
  propLogic55 _ _ _ Shared02.fact614 Shared03.fact1025 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact965 : LocallyCompactSpace (sp83) :=
  propLogic55 _ _ _ Shared02.fact624 Shared03.fact193 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact966 : ¬(PrespectralSpace (sp83)) :=
  propLogic41 _ _ _ Shared02.fact620 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact967 : TopologyByExample.CoherentSpace (sp83) :=
  propLogic55 _ _ _ fact942 Shared02.fact422 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact968 : ¬(TopologicalSpace.NoetherianSpace (sp83)) :=
  propLogic41 _ _ _ Shared02.fact632 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact969 : ¬(ZeroDimensionalSpace (sp83)) :=
  propLogic44 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact970 : ¬(Finite (sp83)) :=
  propLogic44 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact971 : ¬(Countable (sp83)) :=
  propLogic41 _ _ _ Shared02.fact608 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact972 : FirstCountableTopology (sp83) :=
  propLogic55 _ _ _ Shared02.fact630 Shared03.fact214 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact973 : ¬(SecondCountableTopology (sp83)) :=
  propLogic41 _ _ _ Shared02.fact628 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact974 : ¬(BaireSpace (sp83)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact975 : T0Space (sp83) :=
  propLogic55 _ _ _ Shared02.fact616 Shared03.fact241 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact976 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact977 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ fact976 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact978 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ fact977 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact979 : TopologyByExample.TDSpace (sp63) :=
  propLogic33 _ _ _ fact978 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition980 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h2019 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h2019
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition981 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2021 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2021
private theorem fact982 : ¬(T1Space (sp63)) :=
  have _h2020 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2022 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic53 _ _ _ Shared03.fact635 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2025 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2026 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic91 _ _ _ Shared03.fact627 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact984 : ¬(T2Space (sp63)) :=
  have _h2029 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2030 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic53 _ _ _ Shared03.fact636 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact985 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ fact977 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact986 : TopologyByExample.DSpace (sp63) :=
  propLogic33 _ _ _ fact985 Shared03.fact624 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact987 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ fact976 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact988 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact987 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact989 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic33 _ _ _ fact988 Shared03.fact637 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact990 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ fact976 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact991 : TopologyByExample.SoberSpace (sp63) :=
  propLogic33 _ _ _ fact990 Shared03.fact633 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact992 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact993 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2049 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2050 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact993 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic20 _ _ _ fact978 fact993 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact996 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2055 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2056 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic54 _ _ _ _ _ fact995 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact997 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic20 _ _ _ fact978 fact993 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact998 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact997 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact999 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2063 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2064 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact998 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1000 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2067 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2068 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact997 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1001 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact1002 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ fact1001 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1003 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic33 _ _ _ fact1002 Shared03.fact622 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1004 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact1005 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact1004 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1006 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact1005 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1007 : ¬(CompactSpace (sp63)) :=
  have _h2079 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2080 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact1006 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1008 : LocallyCompactSpace (sp63) :=
  propLogic33 _ _ _ fact1001 Shared03.fact621 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1009 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact1010 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact1011 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact1010 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1012 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic25 _ _ _ fact1009 fact1011 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1013 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic4 _ _ _ fact987 fact1012 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1014 : ¬(PrespectralSpace (sp63)) :=
  have _h2091 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2092 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact1013 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1015 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h2095 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2096 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic85 _ _ _ _ _ Shared03.fact615 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1016 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact1006 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1017 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h2101 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2102 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact1016 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1018 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2105 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2106 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact1012 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1019 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact992 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1020 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact1019 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1021 : ¬(Finite (sp63)) :=
  have _h2113 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2114 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact1020 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1022 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.GillmanJerisonLambda) := TopologyByExample.TailCleanup2MainClosures.gillmanJerisonLambda_not_hasCountableDispersionSet
private theorem fact1023 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact1022 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1024 : ¬(Countable (sp63)) :=
  have _h2119 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2120 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact1023 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1025 : ¬(FirstCountableTopology (sp63)) :=
  have _h2123 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic12 _ _ fact992 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1026 : ¬(SecondCountableTopology (sp63)) :=
  have _h2126 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic12 _ _ fact1019 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1027 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact1001 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1028 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic33 _ _ _ fact976 fact1027 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1029 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic33 _ _ _ fact1028 fact1027 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1030 : BaireSpace (sp63) :=
  have _h2135 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  have _h2136 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic90 _ _ _ _ _ _ _ fact1029 Shared03.fact621 Shared03.fact637 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1031 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ fact977 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1032 : T0Space (sp63) :=
  propLogic33 _ _ _ fact1031 Shared03.fact632 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1033 : TopologyByExample.TDSpace (sp71) :=
  propLogic2 _ _ fact978 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1034 : ¬(T1Space (sp71)) :=
  have _h2145 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h2148 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1036 : ¬(T2Space (sp71)) :=
  have _h2151 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1037 : TopologyByExample.DSpace (sp71) :=
  propLogic2 _ _ fact985 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1038 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic2 _ _ fact988 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1039 : TopologyByExample.SoberSpace (sp71) :=
  propLogic2 _ _ fact990 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic12 _ _ fact993 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic130 _ _ _ fact995 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic10 _ _ fact998 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic10 _ _ fact997 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1044 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic2 _ _ fact1002 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1045 : ¬(CompactSpace (sp71)) :=
  propLogic10 _ _ fact1006 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1046 : LocallyCompactSpace (sp71) :=
  propLogic2 _ _ fact1001 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1047 : ¬(PrespectralSpace (sp71)) :=
  propLogic10 _ _ fact1013 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1048 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ fact987 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1049 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic2 _ _ fact1048 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1050 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic10 _ _ fact1016 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1051 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h2182 : Nonempty TopologyByExample.GillmanJerisonLambda := condition980
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1052 : ¬(Finite (sp71)) :=
  propLogic10 _ _ fact1020 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1053 : ¬(Countable (sp71)) :=
  propLogic10 _ _ fact1023 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1054 : ¬(FirstCountableTopology (sp71)) :=
  propLogic10 _ _ fact992 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1055 : ¬(SecondCountableTopology (sp71)) :=
  propLogic10 _ _ fact1019 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1056 : BaireSpace (sp71) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1057 : T0Space (sp71) :=
  propLogic2 _ _ fact1031 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1058 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic18 _ _ fact225 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1059 : ¬(T1Space (sp4)) :=
  have _h2199 : Nonempty (sp18) := condition298
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact1060 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2202 : Nonempty (sp18) := condition298
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact1061 : ¬(T2Space (sp4)) :=
  have _h2205 : Nonempty (sp18) := condition298
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact1062 : TopologyByExample.DSpace (sp4) :=
  propLogic16 _ _ fact229 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1063 : TopologyByExample.WellFilteredSpace (sp4) :=
  propLogic16 _ _ fact230 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1064 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic18 _ _ fact231 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1065 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic15 _ _ fact232 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1066 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic46 _ _ _ fact233 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1067 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic18 _ _ fact234 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1068 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic18 _ _ fact235 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1069 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic18 _ _ fact236 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1070 : ¬(CompactSpace (sp4)) :=
  propLogic18 _ _ fact237 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1071 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic18 _ _ fact238 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1072 : ¬(PrespectralSpace (sp4)) :=
  propLogic18 _ _ fact239 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1073 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic18 _ _ fact240 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1074 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic18 _ _ fact241 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1075 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2234 : Nonempty (sp18) := condition298
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact1076 : ¬(Finite (sp4)) :=
  propLogic18 _ _ fact243 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1077 : Countable (sp4) :=
  propLogic16 _ _ fact244 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1078 : ¬(FirstCountableTopology (sp4)) :=
  propLogic18 _ _ fact245 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1079 : ¬(SecondCountableTopology (sp4)) :=
  propLogic18 _ _ fact246 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1080 : BaireSpace (sp4) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1081 : T0Space (sp4) :=
  propLogic16 _ _ fact248 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1082 : TopologyByExample.TDSpace (sp24) :=
  propLogic16 _ _ fact249 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1083 : ¬(T1Space (sp24)) :=
  have _h2251 : Nonempty (sp55) := condition324
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1084 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h2254 : Nonempty (sp55) := condition324
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1085 : ¬(T2Space (sp24)) :=
  have _h2257 : Nonempty (sp55) := condition324
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1086 : TopologyByExample.DSpace (sp24) :=
  propLogic16 _ _ fact253 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1087 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic16 _ _ fact254 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1088 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic18 _ _ fact255 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic15 _ _ fact256 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1090 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic46 _ _ _ fact257 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1091 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic18 _ _ fact258 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1092 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic18 _ _ fact259 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1093 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic18 _ _ fact260 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1094 : ¬(CompactSpace (sp24)) :=
  propLogic18 _ _ fact261 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1095 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic18 _ _ fact262 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1096 : ¬(PrespectralSpace (sp24)) :=
  propLogic18 _ _ fact263 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1097 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic18 _ _ fact264 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1098 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic18 _ _ fact265 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1099 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h2286 : Nonempty (sp55) := condition324
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1100 : ¬(Finite (sp24)) :=
  propLogic18 _ _ fact267 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1101 : Countable (sp24) :=
  propLogic16 _ _ fact268 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1102 : ¬(FirstCountableTopology (sp24)) :=
  propLogic18 _ _ fact269 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1103 : ¬(SecondCountableTopology (sp24)) :=
  propLogic18 _ _ fact270 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1104 : BaireSpace (sp24) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1105 : T0Space (sp24) :=
  propLogic16 _ _ fact272 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1106 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic10 _ _ fact297 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1107 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact1106 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1108 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic10 _ _ fact313 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1109 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact1108 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1110 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1111 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2313 : Nonempty (sp18) := condition298
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp18)))
private theorem fact1112 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic12 _ _ fact1111 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1113 : ¬(T2Space (sp0)) :=
  propLogic31 _ _ _ fact1110 fact1112 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1114 : TopologyByExample.DSpace (sp0) :=
  propLogic2 _ _ fact302 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1115 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic2 _ _ fact303 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1116 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic10 _ _ fact304 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1117 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic12 _ _ fact305 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1118 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic130 _ _ _ fact306 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1119 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic10 _ _ fact307 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1120 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic10 _ _ fact308 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1121 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic10 _ _ fact309 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1122 : CompactSpace (sp0) :=
  propLogic2 _ _ fact310 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1123 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic10 _ _ fact311 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1124 : ¬(PrespectralSpace (sp0)) :=
  propLogic10 _ _ fact312 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1125 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic10 _ _ fact314 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1126 : LocallyPathConnectedSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1127 : LocallyConnectedSpace (sp0) :=
  propLogic9 _ _ fact1126 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1128 : CountablyCompactSpace (sp6) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp18)))
private theorem fact1129 : CountablyCompactSpace (sp0) :=
  propLogic2 _ _ fact1128 («conditional_rule.closed-extension-countably-compact» (X := (sp6)))
private theorem fact1130 : ¬(FirstCountableTopology (sp0)) :=
  propLogic10 _ _ fact318 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1131 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic25 _ _ _ fact1129 fact1130 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1132 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic25 _ _ _ fact1127 fact1131 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1133 : ¬(Finite (sp0)) :=
  propLogic10 _ _ fact316 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1134 : Countable (sp0) :=
  propLogic2 _ _ fact317 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1135 : ¬(SecondCountableTopology (sp0)) :=
  propLogic10 _ _ fact319 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1136 : BaireSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1137 : T0Space (sp0) :=
  propLogic2 _ _ fact321 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1138 : TopologyByExample.TDSpace (sp8) :=
  propLogic2 _ _ fact322 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1139 : Countable (sp8) :=
  propLogic2 _ _ fact343 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1140 : TopologyByExample.UltraconnectedSpace (sp28) :=
  propLogic5 _ («conditional_rule.open-extension-ultraconnected» (X := (sp55)))
private theorem fact1141 : TopologyByExample.UltraconnectedSpace (sp8) :=
  propLogic2 _ _ fact1140 («conditional_rule.closed-extension-ultraconnected» (X := (sp28)))
private theorem fact1142 : NormalSpace (sp8) :=
  propLogic9 _ _ fact1141 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp8)))
private theorem fact1143 : CountablyCompactSpace (sp28) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1144 : CountablyCompactSpace (sp8) :=
  propLogic2 _ _ fact1143 («conditional_rule.closed-extension-countably-compact» (X := (sp28)))
private theorem fact1145 : ¬(FirstCountableTopology (sp8)) :=
  propLogic10 _ _ fact344 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1146 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic25 _ _ _ fact1144 fact1145 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp8)))
private theorem fact1147 : ¬(T1Space (sp8)) :=
  propLogic88 _ _ _ _ fact1139 fact1142 fact1146 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp8)))
private theorem fact1148 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic10 _ _ fact339 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1149 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic3 _ _ fact1148 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1150 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1151 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h2394 : Nonempty (sp55) := condition324
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1152 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic12 _ _ fact1151 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1153 : ¬(T2Space (sp8)) :=
  propLogic31 _ _ _ fact1150 fact1152 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1154 : TopologyByExample.DSpace (sp8) :=
  propLogic2 _ _ fact328 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1155 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic2 _ _ fact329 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1156 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic10 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1157 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic12 _ _ fact331 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1158 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic130 _ _ _ fact332 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1159 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic10 _ _ fact333 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1160 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic10 _ _ fact334 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1161 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic10 _ _ fact335 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1162 : CompactSpace (sp8) :=
  propLogic2 _ _ fact336 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1163 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic10 _ _ fact337 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1164 : ¬(PrespectralSpace (sp8)) :=
  propLogic10 _ _ fact338 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1165 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic10 _ _ fact340 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1166 : LocallyPathConnectedSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp28)))
private theorem fact1167 : LocallyConnectedSpace (sp8) :=
  propLogic9 _ _ fact1166 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp8)))
private theorem fact1168 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic25 _ _ _ fact1167 fact1146 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp8)))
private theorem fact1169 : ¬(Finite (sp8)) :=
  propLogic10 _ _ fact342 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1170 : ¬(SecondCountableTopology (sp8)) :=
  propLogic10 _ _ fact345 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1171 : BaireSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1172 : T0Space (sp8) :=
  propLogic2 _ _ fact347 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1173 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic18 _ _ fact384 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1174 : ¬(T1Space (sp14)) :=
  have _h2439 : Nonempty (sp38) := condition556
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1175 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2442 : Nonempty (sp38) := condition556
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1176 : ¬(T2Space (sp14)) :=
  have _h2445 : Nonempty (sp38) := condition556
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1177 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic18 _ _ fact388 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1178 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic18 _ _ fact389 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1179 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic18 _ _ fact390 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1180 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ fact397 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1181 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic46 _ _ _ fact405 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1182 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic18 _ _ fact413 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1183 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic18 _ _ fact417 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1184 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic18 _ _ fact420 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1185 : ¬(CompactSpace (sp14)) :=
  propLogic18 _ _ fact423 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1186 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic18 _ _ fact424 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1187 : ¬(PrespectralSpace (sp14)) :=
  propLogic18 _ _ fact425 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1188 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic18 _ _ fact426 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1189 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic18 _ _ fact428 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1190 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2474 : Nonempty (sp38) := condition556
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1191 : ¬(Finite (sp14)) :=
  propLogic18 _ _ fact433 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1192 : ¬(Countable (sp14)) :=
  propLogic18 _ _ fact434 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1193 : FirstCountableTopology (sp14) :=
  propLogic16 _ _ fact436 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1194 : ¬(SecondCountableTopology (sp14)) :=
  propLogic18 _ _ fact441 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1195 : BaireSpace (sp14) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1196 : T0Space (sp14) :=
  propLogic16 _ _ fact444 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1197 : TopologyByExample.TDSpace (sp34) :=
  propLogic52 _ _ _ fact403 Shared03.fact963 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1198 : ¬(T1Space (sp34)) :=
  propLogic51 _ _ _ Shared03.fact966 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1199 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic51 _ _ _ Shared03.fact954 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1200 : ¬(T2Space (sp34)) :=
  propLogic51 _ _ _ Shared03.fact968 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1201 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic51 _ _ _ Shared03.fact947 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1202 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic51 _ _ _ Shared03.fact969 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1203 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic51 _ _ _ Shared03.fact961 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1204 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic49 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1205 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic49 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1206 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic49 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1207 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic49 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1208 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic49 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1209 : ¬(CompactSpace (sp34)) :=
  propLogic49 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1210 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic49 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1211 : ¬(PrespectralSpace (sp34)) :=
  propLogic49 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1212 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic51 _ _ _ Shared03.fact939 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1213 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic49 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1214 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic49 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1215 : ¬(Finite (sp34)) :=
  propLogic49 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1216 : ¬(Countable (sp34)) :=
  propLogic49 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1217 : FirstCountableTopology (sp34) :=
  propLogic52 _ _ _ fact435 Shared03.fact952 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1218 : ¬(SecondCountableTopology (sp34)) :=
  propLogic49 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1219 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact1220 : BaireSpace (sp34) :=
  propLogic52 _ _ _ fact1219 Shared03.fact936 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1221 : T0Space (sp34) :=
  propLogic52 _ _ _ fact443 Shared03.fact965 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1222 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic18 _ _ fact469 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1223 : ¬(T1Space (sp5)) :=
  have _h2539 : Nonempty (sp19) := condition607
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact1224 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2542 : Nonempty (sp19) := condition607
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact1225 : ¬(T2Space (sp5)) :=
  have _h2545 : Nonempty (sp19) := condition607
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact1226 : TopologyByExample.DSpace (sp5) :=
  propLogic16 _ _ fact475 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1227 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic18 _ _ fact476 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1228 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic18 _ _ fact477 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1229 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic15 _ _ fact478 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1230 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic46 _ _ _ fact479 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1231 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic18 _ _ fact480 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1232 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic18 _ _ fact481 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1233 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic18 _ _ fact485 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1234 : ¬(CompactSpace (sp5)) :=
  propLogic18 _ _ fact487 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1235 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic18 _ _ fact489 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1236 : ¬(PrespectralSpace (sp5)) :=
  propLogic18 _ _ fact491 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1237 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic18 _ _ fact493 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1238 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic18 _ _ fact495 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1239 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2574 : Nonempty (sp19) := condition607
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1240 : ¬(Finite (sp5)) :=
  propLogic18 _ _ fact497 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1241 : ¬(Countable (sp5)) :=
  propLogic18 _ _ fact499 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1242 : FirstCountableTopology (sp5) :=
  propLogic16 _ _ fact501 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1243 : ¬(SecondCountableTopology (sp5)) :=
  propLogic18 _ _ fact503 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1244 : BaireSpace (sp5) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1245 : T0Space (sp5) :=
  propLogic16 _ _ fact506 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1246 : TopologyByExample.TDSpace (sp25) :=
  propLogic16 _ _ fact531 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1247 : ¬(T1Space (sp25)) :=
  have _h2591 : Nonempty (sp57) := condition632
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1248 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2594 : Nonempty (sp57) := condition632
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1249 : ¬(T2Space (sp25)) :=
  have _h2597 : Nonempty (sp57) := condition632
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1250 : TopologyByExample.DSpace (sp25) :=
  propLogic16 _ _ fact535 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1251 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic18 _ _ fact536 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1252 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic18 _ _ fact537 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic15 _ _ fact538 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1254 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic46 _ _ _ fact539 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic18 _ _ fact540 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic18 _ _ fact541 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1257 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic18 _ _ fact542 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1258 : ¬(CompactSpace (sp25)) :=
  propLogic18 _ _ fact543 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1259 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic18 _ _ fact544 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1260 : ¬(PrespectralSpace (sp25)) :=
  propLogic18 _ _ fact545 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1261 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic18 _ _ fact546 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic18 _ _ fact547 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1263 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2626 : Nonempty (sp57) := condition632
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1264 : ¬(Finite (sp25)) :=
  propLogic18 _ _ fact549 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1265 : ¬(Countable (sp25)) :=
  propLogic18 _ _ fact550 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1266 : FirstCountableTopology (sp25) :=
  propLogic16 _ _ fact551 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1267 : ¬(SecondCountableTopology (sp25)) :=
  propLogic18 _ _ fact552 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1268 : BaireSpace (sp25) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1269 : T0Space (sp25) :=
  propLogic16 _ _ fact554 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1270 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic44 _ _ _ Shared02.fact1365 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(T1Space (sp47)) :=
  propLogic44 _ _ _ Shared02.fact1367 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic44 _ _ _ Shared02.fact1357 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : ¬(T2Space (sp47)) :=
  propLogic44 _ _ _ Shared02.fact1368 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : TopologyByExample.DSpace (sp47) :=
  propLogic55 _ _ _ fact473 Shared02.fact1354 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact406 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1276 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic55 _ _ _ fact1275 Shared02.fact1370 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : TopologyByExample.SoberSpace (sp47) :=
  propLogic55 _ _ _ fact418 Shared02.fact1364 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic41 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic41 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic41 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic41 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic41 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : ¬(CompactSpace (sp47)) :=
  propLogic41 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic41 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : ¬(PrespectralSpace (sp47)) :=
  propLogic41 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic44 _ _ _ Shared02.fact1349 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic41 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic41 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : ¬(Finite (sp47)) :=
  propLogic41 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : ¬(Countable (sp47)) :=
  propLogic41 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : FirstCountableTopology (sp47) :=
  propLogic55 _ _ _ fact435 Shared02.fact1356 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : ¬(SecondCountableTopology (sp47)) :=
  propLogic41 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : BaireSpace (sp47) :=
  propLogic55 _ _ _ fact1219 Shared02.fact1345 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1294 : T0Space (sp47) :=
  propLogic55 _ _ _ fact443 Shared02.fact1366 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1295 : TopologyByExample.TDSpace (sp69) :=
  propLogic33 _ _ _ fact403 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1296 : ¬(T1Space (sp69)) :=
  have _h2693 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2694 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic53 _ _ _ Shared03.fact635 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1297 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h2697 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2698 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic91 _ _ _ Shared03.fact627 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1298 : ¬(T2Space (sp69)) :=
  have _h2701 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2702 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic53 _ _ _ Shared03.fact636 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1299 : TopologyByExample.DSpace (sp69) :=
  propLogic33 _ _ _ fact473 Shared03.fact624 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1300 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic33 _ _ _ fact1275 Shared03.fact637 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1301 : TopologyByExample.SoberSpace (sp69) :=
  propLogic33 _ _ _ fact418 Shared03.fact633 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1302 : ¬(AlexandrovDiscrete (sp69)) :=
  have _h2711 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2712 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact396 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1303 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  have _h2715 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2716 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic54 _ _ _ _ _ fact404 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1304 : ¬(TopologyByExample.BSpace (sp69)) :=
  have _h2719 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2720 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact412 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1305 : ¬(TopologyByExample.CSpace (sp69)) :=
  have _h2723 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2724 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact416 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1306 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  have _h2727 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2728 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact419 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1307 : ¬(CompactSpace (sp69)) :=
  have _h2731 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2732 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact422 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1308 : ¬(LocallyCompactSpace (sp69)) :=
  have _h2735 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2736 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic89 _ _ _ fact415 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1309 : ¬(PrespectralSpace (sp69)) :=
  have _h2739 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2740 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact411 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1310 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  have _h2743 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2744 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic85 _ _ _ _ _ Shared03.fact615 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1311 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  have _h2747 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact427 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1312 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h2751 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2752 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact410 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1313 : ¬(Finite (sp69)) :=
  have _h2755 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2756 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact432 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1314 : ¬(Countable (sp69)) :=
  have _h2759 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2760 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ fact431 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1315 : FirstCountableTopology (sp69) :=
  propLogic33 _ _ _ fact435 Shared03.fact626 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1316 : ¬(SecondCountableTopology (sp69)) :=
  have _h2765 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic12 _ _ fact440 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1317 : BaireSpace (sp69) :=
  have _h2768 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2769 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic90 _ _ _ _ _ _ _ fact1219 Shared03.fact621 Shared03.fact637 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1318 : T0Space (sp69) :=
  propLogic33 _ _ _ fact443 Shared03.fact632 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1319 : TopologyByExample.TDSpace (sp72) :=
  propLogic43 _ _ _ fact403 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1320 : T1Space (sp72) :=
  propLogic43 _ _ _ fact402 Shared03.fact922 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1321 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h2778 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2779 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic96 _ _ _ Shared03.fact953 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1322 : ¬(T2Space (sp72)) :=
  have _h2782 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2783 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact967 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1323 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic43 _ _ _ fact1275 Shared03.fact935 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1324 : TopologyByExample.SoberSpace (sp72) :=
  propLogic43 _ _ _ fact418 Shared03.fact934 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp72)) :=
  have _h2790 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2791 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact925 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1326 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  have _h2794 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2795 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic48 _ _ _ _ _ Shared03.fact958 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp72)) :=
  have _h2798 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2799 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact930 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1328 : ¬(TopologyByExample.CSpace (sp72)) :=
  have _h2802 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2803 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact929 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h2806 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2807 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact923 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1330 : ¬(Finite (sp72)) :=
  have _h2810 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2811 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact948 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : BaireSpace (sp72) :=
  have _h2814 : Nonempty TopologyByExample.HalfDisc := condition482
  have _h2815 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic94 _ _ _ _ _ _ _ fact1219 Shared03.fact933 Shared03.fact935 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic10 _ _ fact555 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1333 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic10 _ _ fact560 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1334 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1333 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1335 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic10 _ _ fact571 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1336 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact1335 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1337 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp15)))
private theorem fact1338 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp15)) :=
  have _h2832 : Nonempty (sp38) := condition556
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1339 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic12 _ _ fact1338 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp15)))
private theorem fact1340 : ¬(T2Space (sp2)) :=
  propLogic31 _ _ _ fact1337 fact1339 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1341 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic10 _ _ fact561 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1342 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic10 _ _ fact562 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ fact563 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1344 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic130 _ _ _ fact564 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic10 _ _ fact565 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic10 _ _ fact566 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1347 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic10 _ _ fact567 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1348 : CompactSpace (sp2) :=
  propLogic2 _ _ fact568 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1349 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic10 _ _ fact569 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1350 : ¬(PrespectralSpace (sp2)) :=
  propLogic10 _ _ fact570 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1351 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic10 _ _ fact572 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1352 : ¬(TopologyByExample.CountableDimensionalSpace (sp38)) :=
  propLogic44 _ _ _ Shared02.fact1328 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1353 : ¬(TopologyByExample.CountableDimensionalSpace (sp15)) :=
  propLogic18 _ _ fact1352 («conditional_rule.open-extension-countable-dimensional» (X := (sp38)))
private theorem fact1354 : ¬(TopologyByExample.CountableDimensionalSpace (sp2)) :=
  propLogic10 _ _ fact1353 («conditional_rule.closed-extension-countable-dimensional» (X := (sp15)))
private theorem fact1355 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic3 _ _ fact1354 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp2)))
private theorem fact1356 : ¬(Finite (sp2)) :=
  propLogic10 _ _ fact574 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1357 : ¬(Countable (sp2)) :=
  propLogic10 _ _ fact575 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1358 : FirstCountableTopology (sp2) :=
  propLogic2 _ _ fact576 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1359 : ¬(SecondCountableTopology (sp2)) :=
  propLogic10 _ _ fact577 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1360 : BaireSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1361 : T0Space (sp2) :=
  propLogic2 _ _ fact579 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1362 : TopologyByExample.TDSpace (sp12) :=
  propLogic16 _ _ fact1197 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1363 : Nonempty (sp34) := by
  have h2882 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h2882
  have h2881 : Nonempty (sp34) := inferInstance
  exact h2881
private theorem fact1364 : ¬(T1Space (sp12)) :=
  have _h2883 : Nonempty (sp34) := condition1363
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1365 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2886 : Nonempty (sp34) := condition1363
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1366 : ¬(T2Space (sp12)) :=
  have _h2889 : Nonempty (sp34) := condition1363
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1367 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic18 _ _ fact1201 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1368 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic18 _ _ fact1202 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1369 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic18 _ _ fact1203 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1370 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic18 _ _ fact1204 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1371 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic18 _ _ fact1205 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1372 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic18 _ _ fact1206 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1373 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic18 _ _ fact1207 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1374 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic18 _ _ fact1208 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1375 : CompactSpace (sp12) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1376 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic18 _ _ fact1210 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1377 : ¬(PrespectralSpace (sp12)) :=
  propLogic18 _ _ fact1211 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1378 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic18 _ _ fact1212 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1379 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic18 _ _ fact1213 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1380 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2918 : Nonempty (sp34) := condition1363
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1381 : ¬(Finite (sp12)) :=
  propLogic18 _ _ fact1215 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1382 : ¬(Countable (sp12)) :=
  propLogic18 _ _ fact1216 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1383 : FirstCountableTopology (sp12) :=
  propLogic16 _ _ fact1217 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1384 : ¬(SecondCountableTopology (sp12)) :=
  propLogic18 _ _ fact1218 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1385 : BaireSpace (sp12) :=
  propLogic16 _ _ fact1220 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1386 : T0Space (sp12) :=
  propLogic16 _ _ fact1221 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1387 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic10 _ _ fact605 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1388 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact1387 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1389 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic10 _ _ fact622 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact1389 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1391 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1392 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2945 : Nonempty (sp19) := condition607
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp19)))
private theorem fact1393 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic12 _ _ fact1392 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1394 : ¬(T2Space (sp1)) :=
  propLogic31 _ _ _ fact1391 fact1393 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1395 : TopologyByExample.DSpace (sp1) :=
  propLogic2 _ _ fact611 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1396 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic10 _ _ fact612 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1397 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic10 _ _ fact613 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1398 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic12 _ _ fact614 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1399 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic130 _ _ _ fact615 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic10 _ _ fact616 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1401 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic10 _ _ fact617 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1402 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic10 _ _ fact618 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1403 : CompactSpace (sp1) :=
  propLogic2 _ _ fact619 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1404 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic10 _ _ fact620 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1405 : ¬(PrespectralSpace (sp1)) :=
  propLogic10 _ _ fact621 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1406 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic10 _ _ fact623 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1407 : LocallyPathConnectedSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp7)))
private theorem fact1408 : LocallyConnectedSpace (sp1) :=
  propLogic9 _ _ fact1407 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1409 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-separable» (X := (sp7)))
private theorem fact1410 : ¬(SecondCountableTopology (sp1)) :=
  propLogic10 _ _ fact628 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic13 _ _ _ _ fact1408 fact1409 fact1410 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp1)))
private theorem fact1412 : ¬(Finite (sp1)) :=
  propLogic10 _ _ fact625 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1413 : ¬(Countable (sp1)) :=
  propLogic10 _ _ fact626 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1414 : FirstCountableTopology (sp1) :=
  propLogic2 _ _ fact627 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1415 : BaireSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1416 : T0Space (sp1) :=
  propLogic2 _ _ fact630 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1417 : TopologyByExample.TDSpace (sp9) :=
  propLogic2 _ _ fact631 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact1418 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp31)))
private theorem fact1419 : PreconnectedSpace (sp9) :=
  propLogic9 _ _ fact1418 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1420 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-isolated-point» (X := (sp31)))
private theorem fact1421 : PreconnectedSpace (sp31) :=
  propLogic5 _ («conditional_rule.open-extension-connected» (X := (sp57)))
private theorem fact1422 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact430 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HalfDisc)))
private theorem fact1423 : ¬(TotallyDisconnectedSpace (sp57)) :=
  propLogic49 _ _ _ fact1422 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1424 : ¬(TopologyByExample.HasDispersionPoint (sp31)) :=
  propLogic153 _ _ fact1423 («conditional_rule.open-extension-dispersion-point» (X := (sp57)))
private theorem fact1425 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1426 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic154 _ _ _ fact1425 fact437 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1427 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1426 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1428 : ¬(CompletelyNormalSpace (sp57)) :=
  propLogic49 _ _ _ fact1427 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1429 : ¬(CompletelyNormalSpace (sp31)) :=
  propLogic18 _ _ fact1428 («conditional_rule.open-extension-completely-normal» (X := (sp57)))
private theorem fact1430 : ¬(TopologyByExample.BiconnectedSpace (sp31)) :=
  propLogic155 _ _ _ _ fact633 fact1424 fact1429 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp31)) (h1 := h1) (h3 := h3))
private theorem fact1431 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic156 _ _ _ fact1421 fact1430 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp31)))
private theorem fact1432 : ¬(Subsingleton (sp9)) :=
  propLogic3 _ _ fact1431 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp9)))
private theorem fact1433 : ¬(T1Space (sp9)) :=
  propLogic88 _ _ _ _ fact1419 fact1420 fact1432 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp9)))
private theorem fact1434 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic10 _ _ fact647 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1435 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic3 _ _ fact1434 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1436 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp31)) :=
  have _h3032 : Nonempty (sp57) := condition632
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1437 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic12 _ _ fact1436 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp31)))
private theorem fact1438 : ¬(T2Space (sp9)) :=
  propLogic31 _ _ _ fact1418 fact1437 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1439 : TopologyByExample.DSpace (sp9) :=
  propLogic2 _ _ fact636 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1440 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic10 _ _ fact637 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1441 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic10 _ _ fact638 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1442 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic12 _ _ fact639 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1443 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic130 _ _ _ fact640 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1444 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic10 _ _ fact641 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1445 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic10 _ _ fact642 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1446 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic10 _ _ fact643 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1447 : CompactSpace (sp9) :=
  propLogic2 _ _ fact644 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1448 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic10 _ _ fact645 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1449 : ¬(PrespectralSpace (sp9)) :=
  propLogic10 _ _ fact646 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1450 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic10 _ _ fact648 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1451 : LocallyPathConnectedSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp31)))
private theorem fact1452 : LocallyConnectedSpace (sp9) :=
  propLogic9 _ _ fact1451 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1453 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-separable» (X := (sp31)))
private theorem fact1454 : ¬(SecondCountableTopology (sp9)) :=
  propLogic10 _ _ fact653 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1455 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic13 _ _ _ _ fact1452 fact1453 fact1454 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp9)))
private theorem fact1456 : ¬(Finite (sp9)) :=
  propLogic10 _ _ fact650 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1457 : ¬(Countable (sp9)) :=
  propLogic10 _ _ fact651 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1458 : FirstCountableTopology (sp9) :=
  propLogic2 _ _ fact652 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1459 : BaireSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1460 : T0Space (sp9) :=
  propLogic2 _ _ fact655 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1461 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic18 _ _ fact1270 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1462 : Nonempty (sp47) := by
  have h3084 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h3084
  have h3083 : Nonempty (sp47) := inferInstance
  exact h3083
private theorem fact1463 : ¬(T1Space (sp22)) :=
  have _h3085 : Nonempty (sp47) := condition1462
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact1464 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3088 : Nonempty (sp47) := condition1462
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact1465 : ¬(T2Space (sp22)) :=
  have _h3091 : Nonempty (sp47) := condition1462
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact1466 : TopologyByExample.DSpace (sp22) :=
  propLogic16 _ _ fact1274 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact1467 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic16 _ _ fact1276 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact1468 : TopologyByExample.SoberSpace (sp22) :=
  propLogic16 _ _ fact1277 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact1469 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic18 _ _ fact1278 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact1470 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic18 _ _ fact1279 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact1471 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic18 _ _ fact1280 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact1472 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic18 _ _ fact1281 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact1473 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic18 _ _ fact1282 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact1474 : CompactSpace (sp22) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact1475 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic18 _ _ fact1284 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact1476 : ¬(PrespectralSpace (sp22)) :=
  propLogic18 _ _ fact1285 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact1477 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic18 _ _ fact1286 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact1478 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic18 _ _ fact1287 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact1479 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3120 : Nonempty (sp47) := condition1462
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1480 : ¬(Finite (sp22)) :=
  propLogic18 _ _ fact1289 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact1481 : ¬(Countable (sp22)) :=
  propLogic18 _ _ fact1290 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact1482 : FirstCountableTopology (sp22) :=
  propLogic16 _ _ fact1291 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact1483 : ¬(SecondCountableTopology (sp22)) :=
  propLogic18 _ _ fact1292 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact1484 : BaireSpace (sp22) :=
  propLogic16 _ _ fact1293 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact1485 : T0Space (sp22) :=
  propLogic16 _ _ fact1294 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact1486 : TopologyByExample.TDSpace (sp42) :=
  propLogic16 _ _ fact1319 («conditional_rule.open-extension-t-d» (X := (sp72)))
private theorem fact1487 : ¬(T1Space (sp42)) :=
  have _h3137 : Nonempty (sp72) := condition606
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact1488 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3140 : Nonempty (sp72) := condition606
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact1489 : ¬(T2Space (sp42)) :=
  have _h3143 : Nonempty (sp72) := condition606
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact1490 : TopologyByExample.DSpace (sp42) :=
  propLogic16 _ _ fact474 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact1491 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic16 _ _ fact1323 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact1492 : TopologyByExample.SoberSpace (sp42) :=
  propLogic16 _ _ fact1324 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact1493 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic18 _ _ fact1325 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact1494 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic18 _ _ fact1326 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact1495 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic18 _ _ fact1327 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact1496 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic18 _ _ fact1328 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact1497 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic18 _ _ fact484 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact1498 : CompactSpace (sp42) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact1499 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic18 _ _ fact488 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact1500 : ¬(PrespectralSpace (sp42)) :=
  propLogic18 _ _ fact490 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact1501 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic18 _ _ fact492 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact1502 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic18 _ _ fact494 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact1503 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3172 : Nonempty (sp72) := condition606
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1504 : ¬(Finite (sp42)) :=
  propLogic18 _ _ fact1330 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact1505 : ¬(Countable (sp42)) :=
  propLogic18 _ _ fact498 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact1506 : FirstCountableTopology (sp42) :=
  propLogic16 _ _ fact500 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact1507 : ¬(SecondCountableTopology (sp42)) :=
  propLogic18 _ _ fact502 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact1508 : BaireSpace (sp42) :=
  propLogic16 _ _ fact1331 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact1509 : T0Space (sp42) :=
  propLogic16 _ _ fact505 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact1510 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic18 _ _ fact656 («conditional_rule.closed-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1511 : Nonempty (sp70) := by
  have h3191 : Nonempty TopologyByExample.Helly.Space := condition674
  let : Nonempty TopologyByExample.Helly.Space := h3191
  have h3192 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3192
  have h3190 : Nonempty (sp70) := inferInstance
  exact h3190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1512 : Nonempty (sp17) := by
  have h3193 : Nonempty (sp70) := condition1511
  let : Nonempty (sp70) := h3193
  have h3189 : Nonempty (sp17) := inferInstance
  exact h3189
private theorem fact1513 : ¬(T1Space (sp3)) :=
  have _h3194 : Nonempty (sp17) := condition1512
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp17)))
private theorem fact1514 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h3197 : Nonempty (sp17) := condition1512
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp17)))
private theorem fact1515 : ¬(T2Space (sp3)) :=
  have _h3200 : Nonempty (sp17) := condition1512
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp17)))
private theorem fact1516 : TopologyByExample.DSpace (sp3) :=
  propLogic16 _ _ fact661 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1517 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic18 _ _ fact662 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1518 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic18 _ _ fact663 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1519 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic15 _ _ fact664 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1520 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic46 _ _ _ fact665 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1521 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic18 _ _ fact666 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1522 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic18 _ _ fact667 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1523 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic16 _ _ fact669 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1524 : CompactSpace (sp3) :=
  propLogic16 _ _ fact671 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1525 : LocallyCompactSpace (sp3) :=
  propLogic16 _ _ fact673 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1526 : ¬(PrespectralSpace (sp3)) :=
  propLogic18 _ _ fact676 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1527 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic18 _ _ fact678 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1528 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic18 _ _ fact680 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1529 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h3229 : Nonempty (sp17) := condition1512
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact1530 : ¬(Finite (sp3)) :=
  propLogic18 _ _ fact682 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1531 : ¬(Countable (sp3)) :=
  propLogic18 _ _ fact684 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1532 : FirstCountableTopology (sp3) :=
  propLogic16 _ _ fact686 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1533 : ¬(SecondCountableTopology (sp3)) :=
  propLogic18 _ _ fact688 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1534 : BaireSpace (sp3) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1535 : T0Space (sp3) :=
  propLogic16 _ _ fact691 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1536 : TopologyByExample.TDSpace (sp20) :=
  propLogic16 _ _ Shared00.fact1445 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1537 : Nonempty (sp52) := by
  have h3247 : Nonempty TopologyByExample.Helly.Space := condition674
  let : Nonempty TopologyByExample.Helly.Space := h3247
  have h3246 : Nonempty (sp52) := inferInstance
  exact h3246
private theorem fact1538 : ¬(T1Space (sp20)) :=
  have _h3248 : Nonempty (sp52) := condition1537
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1539 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3251 : Nonempty (sp52) := condition1537
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1540 : ¬(T2Space (sp20)) :=
  have _h3254 : Nonempty (sp52) := condition1537
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1541 : TopologyByExample.DSpace (sp20) :=
  propLogic16 _ _ Shared00.fact1438 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1542 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic18 _ _ fact718 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1543 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic18 _ _ fact719 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1544 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ fact720 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1545 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic46 _ _ _ fact721 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1546 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ fact722 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1547 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic18 _ _ fact723 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1548 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic16 _ _ Shared00.fact1432 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1549 : CompactSpace (sp20) :=
  propLogic16 _ _ Shared00.fact1426 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1550 : LocallyCompactSpace (sp20) :=
  propLogic16 _ _ fact724 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1551 : ¬(PrespectralSpace (sp20)) :=
  propLogic18 _ _ fact725 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1552 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic18 _ _ fact726 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1553 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic18 _ _ fact727 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1554 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3283 : Nonempty (sp52) := condition1537
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1555 : ¬(Finite (sp20)) :=
  propLogic18 _ _ fact729 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1556 : ¬(Countable (sp20)) :=
  propLogic18 _ _ Shared00.fact1435 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1557 : FirstCountableTopology (sp20) :=
  propLogic16 _ _ Shared00.fact1440 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1558 : ¬(SecondCountableTopology (sp20)) :=
  propLogic18 _ _ Shared00.fact1443 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1559 : BaireSpace (sp20) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1560 : T0Space (sp20) :=
  propLogic16 _ _ Shared00.fact1447 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1561 : TopologyByExample.TDSpace (sp68) :=
  propLogic33 _ _ _ Shared02.fact611 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1562 : ¬(T1Space (sp68)) :=
  have _h3300 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3301 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic53 _ _ _ Shared03.fact635 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1563 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h3304 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3305 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic91 _ _ _ Shared03.fact627 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1564 : ¬(T2Space (sp68)) :=
  have _h3308 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3309 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic53 _ _ _ Shared03.fact636 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1565 : TopologyByExample.DSpace (sp68) :=
  propLogic33 _ _ _ Shared02.fact626 Shared03.fact624 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1566 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ Shared02.fact615 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1567 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic33 _ _ _ fact1566 Shared03.fact637 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1568 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ Shared02.fact603 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact1569 : TopologyByExample.SoberSpace (sp68) :=
  propLogic33 _ _ _ fact1568 Shared03.fact633 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1570 : ¬(AlexandrovDiscrete (sp68)) :=
  have _h3322 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3323 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ Shared02.fact610 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1571 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  have _h3326 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3327 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic54 _ _ _ _ _ Shared02.fact633 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1572 : ¬(TopologyByExample.BSpace (sp68)) :=
  have _h3330 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3331 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ Shared02.fact613 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1573 : ¬(TopologyByExample.CSpace (sp68)) :=
  have _h3334 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3335 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ Shared02.fact612 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1574 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic33 _ _ _ Shared02.fact625 Shared03.fact622 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1575 : CompactSpace (sp68) :=
  propLogic33 _ _ _ Shared02.fact614 Shared03.fact616 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1576 : LocallyCompactSpace (sp68) :=
  propLogic33 _ _ _ Shared02.fact624 Shared03.fact621 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1577 : ¬(PrespectralSpace (sp68)) :=
  have _h3344 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3345 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ Shared02.fact620 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1578 : ¬(TopologyByExample.CoherentSpace (sp68)) :=
  have _h3348 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3349 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic85 _ _ _ _ _ Shared03.fact615 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1579 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  have _h3352 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3353 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ Shared02.fact632 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1580 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h3356 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3357 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ Shared02.fact619 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1581 : ¬(Finite (sp68)) :=
  have _h3360 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3361 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ Shared02.fact629 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1582 : ¬(Countable (sp68)) :=
  have _h3364 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3365 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic50 _ _ _ Shared02.fact608 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1583 : FirstCountableTopology (sp68) :=
  propLogic33 _ _ _ Shared02.fact630 Shared03.fact626 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1584 : ¬(SecondCountableTopology (sp68)) :=
  have _h3370 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic12 _ _ Shared02.fact628 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1585 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ Shared02.fact614 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1586 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic33 _ _ _ fact1585 Shared02.fact623 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1587 : BaireSpace (sp68) :=
  have _h3377 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3378 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition981
  propLogic90 _ _ _ _ _ _ _ fact1586 Shared03.fact621 Shared03.fact637 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1588 : T0Space (sp68) :=
  propLogic33 _ _ _ Shared02.fact616 Shared03.fact632 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1589 : TopologyByExample.TDSpace (sp70) :=
  propLogic43 _ _ _ Shared02.fact611 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1590 : T1Space (sp70) :=
  propLogic43 _ _ _ Shared02.fact604 Shared03.fact922 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1591 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h3387 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3388 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic96 _ _ _ Shared03.fact953 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1592 : ¬(T2Space (sp70)) :=
  have _h3391 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3392 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact967 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1593 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic43 _ _ _ fact1566 Shared03.fact935 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1594 : TopologyByExample.SoberSpace (sp70) :=
  propLogic43 _ _ _ fact1568 Shared03.fact934 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1595 : ¬(AlexandrovDiscrete (sp70)) :=
  have _h3399 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact925 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1596 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  have _h3403 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3404 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic48 _ _ _ _ _ Shared03.fact958 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1597 : ¬(TopologyByExample.BSpace (sp70)) :=
  have _h3407 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3408 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact930 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1598 : ¬(TopologyByExample.CSpace (sp70)) :=
  have _h3411 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3412 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact929 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1599 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h3415 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3416 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact923 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1600 : ¬(Finite (sp70)) :=
  have _h3419 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3420 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic44 _ _ _ Shared03.fact948 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1601 : BaireSpace (sp70) :=
  have _h3423 : Nonempty TopologyByExample.Helly.Space := condition674
  have _h3424 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic94 _ _ _ _ _ _ _ fact1586 Shared03.fact933 Shared03.fact935 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1602 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic18 _ _ fact731 («conditional_rule.closed-extension-t-d» (X := (sp77)))
private theorem fact1603 : ¬(T1Space (sp50)) :=
  have _h3429 : Nonempty (sp77) := condition853
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp77)))
private theorem fact1604 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3432 : Nonempty (sp77) := condition853
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp77)))
private theorem fact1605 : ¬(T2Space (sp50)) :=
  have _h3435 : Nonempty (sp77) := condition853
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp77)))
private theorem fact1606 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic18 _ _ fact735 («conditional_rule.closed-extension-d-space» (X := (sp77)))
private theorem fact1607 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic18 _ _ fact736 («conditional_rule.closed-extension-well-filtered» (X := (sp77)))
private theorem fact1608 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic18 _ _ fact737 («conditional_rule.closed-extension-sober» (X := (sp77)))
private theorem fact1609 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic15 _ _ fact738 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp77)))
private theorem fact1610 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic46 _ _ _ fact739 («conditional_rule.closed-extension-scott» (X := (sp77)))
private theorem fact1611 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic18 _ _ fact740 («conditional_rule.closed-extension-b-space» (X := (sp77)))
private theorem fact1612 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic18 _ _ fact741 («conditional_rule.closed-extension-c-space» (X := (sp77)))
private theorem fact1613 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic18 _ _ fact742 («conditional_rule.closed-extension-core-compact» (X := (sp77)))
private theorem fact1614 : ¬(CompactSpace (sp50)) :=
  propLogic18 _ _ fact743 («conditional_rule.closed-extension-compact» (X := (sp77)))
private theorem fact1615 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic18 _ _ fact744 («conditional_rule.closed-extension-locally-compact» (X := (sp77)))
private theorem fact1616 : ¬(PrespectralSpace (sp50)) :=
  propLogic18 _ _ fact745 («conditional_rule.closed-extension-compact-open-basis» (X := (sp77)))
private theorem fact1617 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic16 _ _ fact747 («conditional_rule.closed-extension-coherent» (X := (sp77)))
private theorem fact1618 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic18 _ _ fact748 («conditional_rule.closed-extension-noetherian» (X := (sp77)))
private theorem fact1619 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3464 : Nonempty (sp77) := condition853
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact1620 : ¬(Finite (sp50)) :=
  propLogic18 _ _ fact750 («conditional_rule.closed-extension-finite» (X := (sp77)))
private theorem fact1621 : ¬(Countable (sp50)) :=
  propLogic18 _ _ fact751 («conditional_rule.closed-extension-countable» (X := (sp77)))
private theorem fact1622 : FirstCountableTopology (sp50) :=
  propLogic16 _ _ fact752 («conditional_rule.closed-extension-first-countable» (X := (sp77)))
private theorem fact1623 : ¬(SecondCountableTopology (sp50)) :=
  propLogic18 _ _ fact753 («conditional_rule.closed-extension-second-countable» (X := (sp77)))
private theorem fact1624 : BaireSpace (sp50) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp77)))
private theorem fact1625 : T0Space (sp50) :=
  propLogic16 _ _ fact755 («conditional_rule.closed-extension-t0» (X := (sp77)))
private theorem fact1626 : TopologyByExample.TDSpace (sp67) :=
  propLogic55 _ _ _ fact403 Shared03.fact424 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1627 : ¬(T1Space (sp67)) :=
  propLogic44 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1628 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact421 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1629 : ¬(T2Space (sp67)) :=
  propLogic44 _ _ _ Shared03.fact426 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1630 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact414 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1631 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact420 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1632 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact423 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1633 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic41 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1634 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1635 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic41 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1636 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic41 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1637 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic41 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1638 : ¬(CompactSpace (sp67)) :=
  propLogic41 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1639 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic41 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1640 : ¬(PrespectralSpace (sp67)) :=
  propLogic41 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1641 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic55 _ _ _ fact746 Shared03.fact407 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1642 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic41 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1643 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic44 _ _ _ Shared03.fact429 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1644 : ¬(Finite (sp67)) :=
  propLogic44 _ _ _ Shared03.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1645 : ¬(Countable (sp67)) :=
  propLogic44 _ _ _ Shared03.fact413 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1646 : FirstCountableTopology (sp67) :=
  propLogic55 _ _ _ fact435 Shared03.fact417 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1647 : ¬(SecondCountableTopology (sp67)) :=
  propLogic44 _ _ _ Shared03.fact422 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1648 : BaireSpace (sp67) :=
  propLogic55 _ _ _ fact1219 Shared03.fact404 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1649 : T0Space (sp67) :=
  propLogic55 _ _ _ fact443 Shared03.fact419 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1650 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic18 _ _ fact780 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1651 : ¬(T1Space (sp32)) :=
  have _h3529 : Nonempty (sp61) := condition878
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1652 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h3532 : Nonempty (sp61) := condition878
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1653 : ¬(T2Space (sp32)) :=
  have _h3535 : Nonempty (sp61) := condition878
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1654 : TopologyByExample.DSpace (sp32) :=
  propLogic16 _ _ fact784 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1655 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic18 _ _ fact785 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1656 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic18 _ _ fact786 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1657 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic15 _ _ fact787 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1658 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic46 _ _ _ fact788 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1659 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic18 _ _ fact789 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1660 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic18 _ _ fact790 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1661 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic18 _ _ fact791 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1662 : ¬(CompactSpace (sp32)) :=
  propLogic18 _ _ fact792 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1663 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic18 _ _ fact793 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1664 : ¬(PrespectralSpace (sp32)) :=
  propLogic18 _ _ fact794 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1665 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic16 _ _ fact795 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1666 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic18 _ _ fact796 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1667 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h3564 : Nonempty (sp61) := condition878
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1668 : ¬(Finite (sp32)) :=
  propLogic18 _ _ fact798 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1669 : ¬(Countable (sp32)) :=
  propLogic18 _ _ fact799 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1670 : FirstCountableTopology (sp32) :=
  propLogic16 _ _ fact800 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1671 : ¬(SecondCountableTopology (sp32)) :=
  propLogic18 _ _ fact801 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1672 : BaireSpace (sp32) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1673 : T0Space (sp32) :=
  propLogic16 _ _ fact803 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1674 : TopologyByExample.TDSpace (sp64) :=
  propLogic16 _ _ fact828 («conditional_rule.closed-extension-t-d» (X := (sp84)))
private theorem fact1675 : ¬(T1Space (sp64)) :=
  have _h3581 : Nonempty (sp84) := condition903
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp84)))
private theorem fact1676 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3584 : Nonempty (sp84) := condition903
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp84)))
private theorem fact1677 : ¬(T2Space (sp64)) :=
  have _h3587 : Nonempty (sp84) := condition903
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp84)))
private theorem fact1678 : TopologyByExample.DSpace (sp64) :=
  propLogic16 _ _ fact832 («conditional_rule.closed-extension-d-space» (X := (sp84)))
private theorem fact1679 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic18 _ _ fact833 («conditional_rule.closed-extension-well-filtered» (X := (sp84)))
private theorem fact1680 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic18 _ _ fact834 («conditional_rule.closed-extension-sober» (X := (sp84)))
private theorem fact1681 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic15 _ _ fact835 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp84)))
private theorem fact1682 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic46 _ _ _ fact836 («conditional_rule.closed-extension-scott» (X := (sp84)))
private theorem fact1683 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic18 _ _ fact837 («conditional_rule.closed-extension-b-space» (X := (sp84)))
private theorem fact1684 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic18 _ _ fact838 («conditional_rule.closed-extension-c-space» (X := (sp84)))
private theorem fact1685 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic18 _ _ fact839 («conditional_rule.closed-extension-core-compact» (X := (sp84)))
private theorem fact1686 : ¬(CompactSpace (sp64)) :=
  propLogic18 _ _ fact840 («conditional_rule.closed-extension-compact» (X := (sp84)))
private theorem fact1687 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic18 _ _ fact841 («conditional_rule.closed-extension-locally-compact» (X := (sp84)))
private theorem fact1688 : ¬(PrespectralSpace (sp64)) :=
  propLogic18 _ _ fact842 («conditional_rule.closed-extension-compact-open-basis» (X := (sp84)))
private theorem fact1689 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic16 _ _ fact843 («conditional_rule.closed-extension-coherent» (X := (sp84)))
private theorem fact1690 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic18 _ _ fact844 («conditional_rule.closed-extension-noetherian» (X := (sp84)))
private theorem fact1691 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3616 : Nonempty (sp84) := condition903
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp84)))
private theorem fact1692 : ¬(Finite (sp64)) :=
  propLogic18 _ _ fact846 («conditional_rule.closed-extension-finite» (X := (sp84)))
private theorem fact1693 : ¬(Countable (sp64)) :=
  propLogic18 _ _ fact847 («conditional_rule.closed-extension-countable» (X := (sp84)))
private theorem fact1694 : FirstCountableTopology (sp64) :=
  propLogic16 _ _ fact848 («conditional_rule.closed-extension-first-countable» (X := (sp84)))
private theorem fact1695 : ¬(SecondCountableTopology (sp64)) :=
  propLogic18 _ _ fact849 («conditional_rule.closed-extension-second-countable» (X := (sp84)))
private theorem fact1696 : BaireSpace (sp64) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp84)))
private theorem fact1697 : T0Space (sp64) :=
  propLogic16 _ _ fact851 («conditional_rule.closed-extension-t0» (X := (sp84)))
private theorem fact1698 : ¬(TopologyByExample.TDSpace (sp76)) :=
  propLogic53 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1699 : ¬(T1Space (sp76)) :=
  propLogic53 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1700 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic53 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1701 : ¬(T2Space (sp76)) :=
  propLogic53 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1702 : TopologyByExample.DSpace (sp76) :=
  propLogic87 _ _ _ fact473 Shared03.fact207 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1703 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic87 _ _ _ fact1275 Shared03.fact797 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1704 : TopologyByExample.SoberSpace (sp76) :=
  propLogic87 _ _ _ fact418 Shared03.fact796 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1705 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic50 _ _ _ fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1706 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic50 _ _ _ fact404 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1707 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic50 _ _ _ fact412 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1708 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic50 _ _ _ fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1709 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic50 _ _ _ fact419 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1710 : ¬(CompactSpace (sp76)) :=
  propLogic50 _ _ _ fact422 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1711 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic50 _ _ _ fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1712 : ¬(PrespectralSpace (sp76)) :=
  propLogic50 _ _ _ fact411 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1713 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic87 _ _ _ fact746 Shared03.fact766 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1714 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic50 _ _ _ fact427 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1715 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic50 _ _ _ fact410 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1716 : ¬(Finite (sp76)) :=
  propLogic50 _ _ _ fact432 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1717 : ¬(Countable (sp76)) :=
  propLogic50 _ _ _ fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1718 : FirstCountableTopology (sp76) :=
  propLogic87 _ _ _ fact435 Shared03.fact217 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1719 : ¬(SecondCountableTopology (sp76)) :=
  propLogic50 _ _ _ fact440 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1720 : BaireSpace (sp76) :=
  propLogic87 _ _ _ fact1219 Shared02.fact714 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1721 : T0Space (sp76) :=
  propLogic87 _ _ _ fact443 Shared03.fact242 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1722 : TopologyByExample.TDSpace (sp79) :=
  propLogic2 _ _ fact403 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1723 : ¬(T1Space (sp79)) :=
  have _h3681 : Nonempty TopologyByExample.HalfDisc := condition482
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1724 : ¬(TopologyByExample.KCSpace (sp79)) :=
  have _h3684 : Nonempty TopologyByExample.HalfDisc := condition482
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1725 : ¬(T2Space (sp79)) :=
  have _h3687 : Nonempty TopologyByExample.HalfDisc := condition482
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1726 : TopologyByExample.DSpace (sp79) :=
  propLogic2 _ _ fact473 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1727 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic2 _ _ fact1275 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1728 : TopologyByExample.SoberSpace (sp79) :=
  propLogic2 _ _ fact418 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1729 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic12 _ _ fact396 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1730 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic130 _ _ _ fact404 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1731 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic10 _ _ fact412 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1732 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic10 _ _ fact416 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1733 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  propLogic10 _ _ fact419 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1734 : ¬(CompactSpace (sp79)) :=
  propLogic10 _ _ fact422 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1735 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic10 _ _ fact415 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1736 : ¬(PrespectralSpace (sp79)) :=
  propLogic10 _ _ fact411 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1737 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic2 _ _ fact746 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1738 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic10 _ _ fact427 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1739 : ¬(ZeroDimensionalSpace (sp79)) :=
  have _h3716 : Nonempty TopologyByExample.HalfDisc := condition482
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1740 : ¬(Finite (sp79)) :=
  propLogic10 _ _ fact432 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1741 : ¬(Countable (sp79)) :=
  propLogic10 _ _ fact431 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1742 : FirstCountableTopology (sp79) :=
  propLogic2 _ _ fact435 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1743 : ¬(SecondCountableTopology (sp79)) :=
  propLogic10 _ _ fact440 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1744 : BaireSpace (sp79) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1745 : T0Space (sp79) :=
  propLogic2 _ _ fact443 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1746 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic10 _ _ fact852 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1747 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic10 _ _ fact857 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1748 : ¬(T1Space (sp21)) :=
  propLogic3 _ _ fact1747 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp21)))
private theorem fact1749 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic10 _ _ fact858 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1750 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic1 _ _ fact1749 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1751 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1752 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  have _h3745 : Nonempty (sp77) := condition853
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp77)))
private theorem fact1753 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic12 _ _ fact1752 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1754 : ¬(T2Space (sp21)) :=
  propLogic31 _ _ _ fact1751 fact1753 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1755 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic10 _ _ fact859 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1756 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic12 _ _ fact860 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1757 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic130 _ _ _ fact861 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1758 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic10 _ _ fact862 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1759 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic10 _ _ fact863 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1760 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic10 _ _ fact864 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1761 : CompactSpace (sp21) :=
  propLogic2 _ _ fact865 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1762 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic10 _ _ fact866 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1763 : ¬(PrespectralSpace (sp21)) :=
  propLogic10 _ _ fact867 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1764 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic2 _ _ fact868 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1765 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic10 _ _ fact869 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1766 : ¬(TopologyByExample.CountableDimensionalSpace (sp77)) :=
  propLogic53 _ _ _ Shared02.fact1327 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1767 : ¬(TopologyByExample.CountableDimensionalSpace (sp53)) :=
  propLogic18 _ _ fact1766 («conditional_rule.open-extension-countable-dimensional» (X := (sp77)))
private theorem fact1768 : ¬(TopologyByExample.CountableDimensionalSpace (sp21)) :=
  propLogic10 _ _ fact1767 («conditional_rule.closed-extension-countable-dimensional» (X := (sp53)))
private theorem fact1769 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic3 _ _ fact1768 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp21)))
private theorem fact1770 : ¬(Finite (sp21)) :=
  propLogic10 _ _ fact871 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1771 : ¬(Countable (sp21)) :=
  propLogic10 _ _ fact872 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1772 : FirstCountableTopology (sp21) :=
  propLogic2 _ _ fact873 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1773 : ¬(SecondCountableTopology (sp21)) :=
  propLogic10 _ _ fact874 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1774 : BaireSpace (sp21) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1775 : T0Space (sp21) :=
  propLogic2 _ _ fact876 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1776 : TopologyByExample.TDSpace (sp37) :=
  propLogic16 _ _ fact1626 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1777 : Nonempty (sp67) := by
  have h3795 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h3795
  have h3794 : Nonempty (sp67) := inferInstance
  exact h3794
private theorem fact1778 : ¬(T1Space (sp37)) :=
  have _h3796 : Nonempty (sp67) := condition1777
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact1779 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3799 : Nonempty (sp67) := condition1777
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact1780 : ¬(T2Space (sp37)) :=
  have _h3802 : Nonempty (sp67) := condition1777
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact1781 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic18 _ _ fact1630 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact1782 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic18 _ _ fact1631 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact1783 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic18 _ _ fact1632 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact1784 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic18 _ _ fact1633 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact1785 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic18 _ _ fact1634 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact1786 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic18 _ _ fact1635 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact1787 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic18 _ _ fact1636 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact1788 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic18 _ _ fact1637 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact1789 : CompactSpace (sp37) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact1790 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic18 _ _ fact1639 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact1791 : ¬(PrespectralSpace (sp37)) :=
  propLogic18 _ _ fact1640 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact1792 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic16 _ _ fact1641 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact1793 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic18 _ _ fact1642 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact1794 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3831 : Nonempty (sp67) := condition1777
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1795 : ¬(Finite (sp37)) :=
  propLogic18 _ _ fact1644 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact1796 : ¬(Countable (sp37)) :=
  propLogic18 _ _ fact1645 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact1797 : FirstCountableTopology (sp37) :=
  propLogic16 _ _ fact1646 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact1798 : ¬(SecondCountableTopology (sp37)) :=
  propLogic18 _ _ fact1647 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact1799 : BaireSpace (sp37) :=
  propLogic16 _ _ fact1648 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact1800 : T0Space (sp37) :=
  propLogic16 _ _ fact1649 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact1801 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic10 _ _ fact877 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1802 : ¬(T1Space (sp11)) :=
  propLogic3 _ _ fact1801 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1803 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic10 _ _ fact883 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1804 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic1 _ _ fact1803 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact1805 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1806 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h3858 : Nonempty (sp61) := condition878
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact1807 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic12 _ _ fact1806 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1808 : ¬(T2Space (sp11)) :=
  propLogic31 _ _ _ fact1805 fact1807 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1809 : TopologyByExample.DSpace (sp11) :=
  propLogic2 _ _ fact882 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1810 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic10 _ _ fact884 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1811 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic12 _ _ fact885 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1812 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic130 _ _ _ fact886 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1813 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic10 _ _ fact887 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1814 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic10 _ _ fact888 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1815 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic10 _ _ fact889 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1816 : CompactSpace (sp11) :=
  propLogic2 _ _ fact890 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1817 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic10 _ _ fact891 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1818 : ¬(PrespectralSpace (sp11)) :=
  propLogic10 _ _ fact892 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1819 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic2 _ _ fact893 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1820 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic10 _ _ fact894 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1821 : LocallyPathConnectedSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1822 : LocallyConnectedSpace (sp11) :=
  propLogic9 _ _ fact1821 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact1823 : TopologicalSpace.SeparableSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-separable» (X := (sp35)))
private theorem fact1824 : ¬(SecondCountableTopology (sp11)) :=
  propLogic10 _ _ fact899 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1825 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic13 _ _ _ _ fact1822 fact1823 fact1824 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp11)))
private theorem fact1826 : ¬(Finite (sp11)) :=
  propLogic10 _ _ fact896 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1827 : ¬(Countable (sp11)) :=
  propLogic10 _ _ fact897 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1828 : FirstCountableTopology (sp11) :=
  propLogic2 _ _ fact898 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1829 : BaireSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1830 : T0Space (sp11) :=
  propLogic2 _ _ fact901 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1831 : TopologyByExample.TDSpace (sp36) :=
  propLogic2 _ _ fact902 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1832 : FirstCountableTopology (sp36) :=
  propLogic2 _ _ fact923 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1833 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic2 _ _ fact918 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1834 : BaireSpace (sp36) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1835 : TopologyByExample.PathPreconnectedSpace (sp36) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp66)))
private theorem fact1836 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp66)) :=
  have _h3920 : Nonempty (sp84) := condition903
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp84)))
private theorem fact1837 : ¬(TopologyByExample.ArcConnectedSpace (sp36)) :=
  propLogic12 _ _ fact1836 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp66)))
private theorem fact1838 : ¬(T2Space (sp36)) :=
  propLogic31 _ _ _ fact1835 fact1837 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp36)))
private theorem fact1839 : ¬(T1Space (sp36)) :=
  propLogic157 _ _ _ _ _ fact1832 fact1833 fact1834 fact1838 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (sp36)))
private theorem fact1840 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic10 _ _ fact908 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1841 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic1 _ _ fact1840 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp36)))
private theorem fact1842 : TopologyByExample.DSpace (sp36) :=
  propLogic2 _ _ fact907 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1843 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic10 _ _ fact909 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1844 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic12 _ _ fact910 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1845 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic130 _ _ _ fact911 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1846 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic10 _ _ fact912 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1847 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic10 _ _ fact913 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1848 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic10 _ _ fact914 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1849 : CompactSpace (sp36) :=
  propLogic2 _ _ fact915 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1850 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic10 _ _ fact916 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1851 : ¬(PrespectralSpace (sp36)) :=
  propLogic10 _ _ fact917 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1852 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic10 _ _ fact919 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1853 : LocallyPathConnectedSpace (sp36) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp66)))
private theorem fact1854 : LocallyConnectedSpace (sp36) :=
  propLogic9 _ _ fact1853 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp36)))
private theorem fact1855 : TopologicalSpace.SeparableSpace (sp36) :=
  propLogic5 _ («conditional_rule.closed-extension-separable» (X := (sp66)))
private theorem fact1856 : ¬(SecondCountableTopology (sp36)) :=
  propLogic10 _ _ fact924 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1857 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic13 _ _ _ _ fact1854 fact1855 fact1856 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp36)))
private theorem fact1858 : ¬(Finite (sp36)) :=
  propLogic10 _ _ fact921 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1859 : ¬(Countable (sp36)) :=
  propLogic10 _ _ fact922 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1860 : T0Space (sp36) :=
  propLogic2 _ _ fact926 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1861 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic18 _ _ fact1698 («conditional_rule.open-extension-t-d» (X := (sp76)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1862 : Nonempty (sp76) := by
  have h3971 : Nonempty TopologyByExample.HalfDisc := condition482
  let : Nonempty TopologyByExample.HalfDisc := h3971
  have h3970 : Nonempty (sp76) := inferInstance
  exact h3970
private theorem fact1863 : ¬(T1Space (sp51)) :=
  have _h3972 : Nonempty (sp76) := condition1862
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact1864 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3975 : Nonempty (sp76) := condition1862
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact1865 : ¬(T2Space (sp51)) :=
  have _h3978 : Nonempty (sp76) := condition1862
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact1866 : TopologyByExample.DSpace (sp51) :=
  propLogic16 _ _ fact1702 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact1867 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic16 _ _ fact1703 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact1868 : TopologyByExample.SoberSpace (sp51) :=
  propLogic16 _ _ fact1704 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact1869 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic18 _ _ fact1705 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact1870 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic18 _ _ fact1706 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact1871 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic18 _ _ fact1707 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact1872 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic18 _ _ fact1708 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact1873 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic18 _ _ fact1709 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact1874 : CompactSpace (sp51) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact1875 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic18 _ _ fact1711 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact1876 : ¬(PrespectralSpace (sp51)) :=
  propLogic18 _ _ fact1712 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact1877 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic16 _ _ fact1713 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact1878 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic18 _ _ fact1714 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact1879 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h4007 : Nonempty (sp76) := condition1862
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact1880 : ¬(Finite (sp51)) :=
  propLogic18 _ _ fact1716 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact1881 : ¬(Countable (sp51)) :=
  propLogic18 _ _ fact1717 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact1882 : FirstCountableTopology (sp51) :=
  propLogic16 _ _ fact1718 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact1883 : ¬(SecondCountableTopology (sp51)) :=
  propLogic18 _ _ fact1719 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact1884 : BaireSpace (sp51) :=
  propLogic16 _ _ fact1720 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact1885 : T0Space (sp51) :=
  propLogic16 _ _ fact1721 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact1886 : TopologyByExample.TDSpace (sp81) :=
  propLogic16 _ _ fact403 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1887 : ¬(T1Space (sp81)) :=
  have _h4024 : Nonempty TopologyByExample.HalfDisc := condition482
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1888 : ¬(TopologyByExample.KCSpace (sp81)) :=
  have _h4027 : Nonempty TopologyByExample.HalfDisc := condition482
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1889 : ¬(T2Space (sp81)) :=
  have _h4030 : Nonempty TopologyByExample.HalfDisc := condition482
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1890 : TopologyByExample.DSpace (sp81) :=
  propLogic16 _ _ fact473 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1891 : TopologyByExample.WellFilteredSpace (sp81) :=
  propLogic16 _ _ fact1275 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1892 : TopologyByExample.SoberSpace (sp81) :=
  propLogic16 _ _ fact418 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1893 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic18 _ _ fact396 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1894 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic18 _ _ fact404 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1895 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic18 _ _ fact412 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1896 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic18 _ _ fact416 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1897 : ¬(TopologyByExample.CoreCompactSpace (sp81)) :=
  propLogic18 _ _ fact419 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1898 : CompactSpace (sp81) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1899 : ¬(LocallyCompactSpace (sp81)) :=
  propLogic18 _ _ fact415 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1900 : ¬(PrespectralSpace (sp81)) :=
  propLogic18 _ _ fact411 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1901 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic16 _ _ fact746 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1902 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic18 _ _ fact427 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1903 : ¬(ZeroDimensionalSpace (sp81)) :=
  have _h4059 : Nonempty TopologyByExample.HalfDisc := condition482
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1904 : ¬(Finite (sp81)) :=
  propLogic18 _ _ fact432 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1905 : ¬(Countable (sp81)) :=
  propLogic18 _ _ fact431 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1906 : FirstCountableTopology (sp81) :=
  propLogic16 _ _ fact435 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1907 : ¬(SecondCountableTopology (sp81)) :=
  propLogic18 _ _ fact440 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1908 : BaireSpace (sp81) :=
  propLogic16 _ _ fact1219 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1909 : T0Space (sp81) :=
  propLogic16 _ _ fact443 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1910 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic18 _ _ fact927 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1911 : Nonempty (sp58) := by
  have h4077 : Nonempty TopologyByExample.Helly.Space := condition674
  let : Nonempty TopologyByExample.Helly.Space := h4077
  have h4076 : Nonempty (sp58) := inferInstance
  exact h4076
private theorem fact1912 : ¬(T1Space (sp30)) :=
  have _h4078 : Nonempty (sp58) := condition1911
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1913 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h4081 : Nonempty (sp58) := condition1911
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1914 : ¬(T2Space (sp30)) :=
  have _h4084 : Nonempty (sp58) := condition1911
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1915 : TopologyByExample.DSpace (sp30) :=
  propLogic16 _ _ fact931 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1916 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic18 _ _ fact932 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1917 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic18 _ _ fact933 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1918 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic15 _ _ fact934 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1919 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic46 _ _ _ fact935 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1920 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic18 _ _ fact936 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1921 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic18 _ _ fact937 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1922 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic16 _ _ fact938 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1923 : CompactSpace (sp30) :=
  propLogic16 _ _ fact939 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1924 : LocallyCompactSpace (sp30) :=
  propLogic16 _ _ fact940 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1925 : ¬(PrespectralSpace (sp30)) :=
  propLogic18 _ _ fact941 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1926 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic16 _ _ fact943 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1927 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic18 _ _ fact944 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1928 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h4113 : Nonempty (sp58) := condition1911
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1929 : ¬(Finite (sp30)) :=
  propLogic18 _ _ fact946 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1930 : ¬(Countable (sp30)) :=
  propLogic18 _ _ fact947 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1931 : FirstCountableTopology (sp30) :=
  propLogic16 _ _ fact948 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1932 : ¬(SecondCountableTopology (sp30)) :=
  propLogic18 _ _ fact949 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1933 : BaireSpace (sp30) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1934 : T0Space (sp30) :=
  propLogic16 _ _ fact951 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1935 : TopologyByExample.TDSpace (sp62) :=
  propLogic16 _ _ fact952 («conditional_rule.closed-extension-t-d» (X := (sp83)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1936 : Nonempty (sp83) := by
  have h4131 : Nonempty TopologyByExample.Helly.Space := condition674
  let : Nonempty TopologyByExample.Helly.Space := h4131
  have h4130 : Nonempty (sp83) := inferInstance
  exact h4130
private theorem fact1937 : ¬(T1Space (sp62)) :=
  have _h4132 : Nonempty (sp83) := condition1936
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp83)))
private theorem fact1938 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h4135 : Nonempty (sp83) := condition1936
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp83)))
private theorem fact1939 : ¬(T2Space (sp62)) :=
  have _h4138 : Nonempty (sp83) := condition1936
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp83)))
private theorem fact1940 : TopologyByExample.DSpace (sp62) :=
  propLogic16 _ _ fact956 («conditional_rule.closed-extension-d-space» (X := (sp83)))
private theorem fact1941 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic18 _ _ fact957 («conditional_rule.closed-extension-well-filtered» (X := (sp83)))
private theorem fact1942 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic18 _ _ fact958 («conditional_rule.closed-extension-sober» (X := (sp83)))
private theorem fact1943 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic15 _ _ fact959 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp83)))
private theorem fact1944 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic46 _ _ _ fact960 («conditional_rule.closed-extension-scott» (X := (sp83)))
private theorem fact1945 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic18 _ _ fact961 («conditional_rule.closed-extension-b-space» (X := (sp83)))
private theorem fact1946 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic18 _ _ fact962 («conditional_rule.closed-extension-c-space» (X := (sp83)))
private theorem fact1947 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic16 _ _ fact963 («conditional_rule.closed-extension-core-compact» (X := (sp83)))
private theorem fact1948 : CompactSpace (sp62) :=
  propLogic16 _ _ fact964 («conditional_rule.closed-extension-compact» (X := (sp83)))
private theorem fact1949 : LocallyCompactSpace (sp62) :=
  propLogic16 _ _ fact965 («conditional_rule.closed-extension-locally-compact» (X := (sp83)))
private theorem fact1950 : ¬(PrespectralSpace (sp62)) :=
  propLogic18 _ _ fact966 («conditional_rule.closed-extension-compact-open-basis» (X := (sp83)))
private theorem fact1951 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic16 _ _ fact967 («conditional_rule.closed-extension-coherent» (X := (sp83)))
private theorem fact1952 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic18 _ _ fact968 («conditional_rule.closed-extension-noetherian» (X := (sp83)))
private theorem fact1953 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h4167 : Nonempty (sp83) := condition1936
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp83)))
private theorem fact1954 : ¬(Finite (sp62)) :=
  propLogic18 _ _ fact970 («conditional_rule.closed-extension-finite» (X := (sp83)))
private theorem fact1955 : ¬(Countable (sp62)) :=
  propLogic18 _ _ fact971 («conditional_rule.closed-extension-countable» (X := (sp83)))
private theorem fact1956 : FirstCountableTopology (sp62) :=
  propLogic16 _ _ fact972 («conditional_rule.closed-extension-first-countable» (X := (sp83)))
private theorem fact1957 : ¬(SecondCountableTopology (sp62)) :=
  propLogic18 _ _ fact973 («conditional_rule.closed-extension-second-countable» (X := (sp83)))
private theorem fact1958 : BaireSpace (sp62) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp83)))
private theorem fact1959 : T0Space (sp62) :=
  propLogic16 _ _ fact975 («conditional_rule.closed-extension-t0» (X := (sp83)))
private theorem fact1960 : ¬(TopologyByExample.TDSpace (sp75)) :=
  propLogic53 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1961 : ¬(T1Space (sp75)) :=
  propLogic53 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1962 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic53 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1963 : ¬(T2Space (sp75)) :=
  propLogic53 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1964 : TopologyByExample.DSpace (sp75) :=
  propLogic87 _ _ _ Shared02.fact626 Shared03.fact207 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1965 : TopologyByExample.WellFilteredSpace (sp75) :=
  propLogic87 _ _ _ fact1566 Shared03.fact797 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1966 : TopologyByExample.SoberSpace (sp75) :=
  propLogic87 _ _ _ fact1568 Shared03.fact796 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1967 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic50 _ _ _ Shared02.fact610 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1968 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic50 _ _ _ Shared02.fact633 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1969 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic50 _ _ _ Shared02.fact613 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1970 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic50 _ _ _ Shared02.fact612 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1971 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic87 _ _ _ Shared02.fact625 Shared03.fact198 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1972 : CompactSpace (sp75) :=
  propLogic87 _ _ _ Shared02.fact614 Shared03.fact1609 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1973 : LocallyCompactSpace (sp75) :=
  propLogic87 _ _ _ Shared02.fact624 Shared03.fact197 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1974 : ¬(PrespectralSpace (sp75)) :=
  propLogic50 _ _ _ Shared02.fact620 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1975 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic87 _ _ _ fact942 Shared03.fact766 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1976 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic50 _ _ _ Shared02.fact632 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1977 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic50 _ _ _ Shared02.fact619 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1978 : ¬(Finite (sp75)) :=
  propLogic50 _ _ _ Shared02.fact629 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1979 : ¬(Countable (sp75)) :=
  propLogic50 _ _ _ Shared02.fact608 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1980 : FirstCountableTopology (sp75) :=
  propLogic87 _ _ _ Shared02.fact630 Shared03.fact217 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1981 : ¬(SecondCountableTopology (sp75)) :=
  propLogic50 _ _ _ Shared02.fact628 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1982 : BaireSpace (sp75) :=
  propLogic87 _ _ _ fact1586 Shared02.fact714 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1983 : T0Space (sp75) :=
  propLogic87 _ _ _ Shared02.fact616 Shared03.fact242 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1984 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact555 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1985 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h4232 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h4232
private theorem fact1986 : ¬(T1Space (sp74)) :=
  have _h4233 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1985
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1987 : ¬(TopologyByExample.KCSpace (sp74)) :=
  have _h4236 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1985
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1988 : ¬(T2Space (sp74)) :=
  have _h4239 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1985
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1989 : ¬(TopologyByExample.DSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact548 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1990 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact557 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1991 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact554 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1992 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic12 _ _ Shared03.fact540 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1993 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic130 _ _ _ Shared03.fact553 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1994 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact542 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1995 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact541 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1996 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic2 _ _ Shared03.fact546 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1997 : ¬(CompactSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact544 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1998 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact539 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1999 : ¬(PrespectralSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact545 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2000 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic2 _ _ Shared03.fact543 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2001 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic10 _ _ Shared03.fact552 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2002 : ¬(ZeroDimensionalSpace (sp74)) :=
  have _h4268 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1985
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2003 : ¬(Finite (sp74)) :=
  propLogic10 _ _ Shared03.fact549 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2004 : ¬(Countable (sp74)) :=
  propLogic10 _ _ Shared03.fact547 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2005 : FirstCountableTopology (sp74) :=
  propLogic2 _ _ Shared03.fact551 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2006 : SecondCountableTopology (sp74) :=
  propLogic2 _ _ Shared03.fact550 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2007 : BaireSpace (sp74) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2008 : T0Space (sp74) :=
  propLogic2 _ _ Shared03.fact556 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2009 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic10 _ _ Shared02.fact785 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2010 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic10 _ _ Shared02.fact769 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2011 : ¬(T1Space (sp41)) :=
  propLogic3 _ _ fact2010 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp41)))
private theorem fact2012 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic10 _ _ Shared02.fact789 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2013 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic1 _ _ fact2012 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp41)))
private theorem fact2014 : TopologyByExample.PathPreconnectedSpace (sp41) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2015 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  have _h4297 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1985
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact2016 : ¬(TopologyByExample.ArcConnectedSpace (sp41)) :=
  propLogic12 _ _ fact2015 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2017 : ¬(T2Space (sp41)) :=
  propLogic31 _ _ _ fact2014 fact2016 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp41)))
private theorem fact2018 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic10 _ _ Shared02.fact783 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2019 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic12 _ _ Shared02.fact754 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2020 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic130 _ _ _ Shared02.fact780 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2021 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic10 _ _ Shared02.fact757 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2022 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic10 _ _ Shared02.fact758 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2023 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic2 _ _ Shared02.fact765 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2024 : CompactSpace (sp41) :=
  propLogic2 _ _ Shared02.fact761 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2025 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic10 _ _ Shared02.fact776 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2026 : ¬(PrespectralSpace (sp41)) :=
  propLogic10 _ _ Shared02.fact763 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2027 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic2 _ _ Shared02.fact760 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2028 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic10 _ _ Shared02.fact778 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2029 : PreconnectedSpace (sp41) :=
  propLogic9 _ _ fact2014 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp41)))
private theorem fact2030 : ¬(IndiscreteTopology (sp41)) :=
  propLogic1 _ _ fact2028 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp41)))
private theorem fact2031 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic25 _ _ _ fact2029 fact2030 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp41)))
private theorem fact2032 : ¬(Finite (sp41)) :=
  propLogic10 _ _ Shared02.fact772 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2033 : ¬(Countable (sp41)) :=
  propLogic10 _ _ Shared02.fact767 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2034 : FirstCountableTopology (sp41) :=
  propLogic2 _ _ Shared02.fact775 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2035 : SecondCountableTopology (sp41) :=
  propLogic2 _ _ Shared02.fact781 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2036 : BaireSpace (sp41) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact2037 : T0Space (sp41) :=
  propLogic2 _ _ Shared02.fact787 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2038 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h4344 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h4345 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4344
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h4345
  have h4343 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4344
    let h_nonempty := h4345
    exact (inferInstance))
  exact h4343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2039 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h4347 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h4347
private theorem fact2040 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4346 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2038
  have _h4348 : Nonempty TopologyByExample.TwoLimitSequence := condition2039
  propLogic50 _ _ _ Shared03.fact1292 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2041 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h4351 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2038
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h4351
  have h4352 : Nonempty TopologyByExample.TwoLimitSequence := condition2039
  let : Nonempty TopologyByExample.TwoLimitSequence := h4352
  have h4350 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h4350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2042 : Nonempty TopologyByExample.Gao.Space := by
  have h4354 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h4354
private theorem fact2043 : ¬(TopologyByExample.TDSpace (sp39)) :=
  have _h4353 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4355 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic50 _ _ _ fact2040 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2044 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact2045 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact2046 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact2045 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2047 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic25 _ _ _ fact2044 fact2046 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2048 : ¬(T1Space (sp39)) :=
  have _h4362 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4363 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic53 _ _ _ fact2047 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2049 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact2050 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact2051 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h4369 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic1 _ _ fact2050 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact2052 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact2049 fact2051 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact2053 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact2052 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact2054 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h4373 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4374 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic91 _ _ _ fact2053 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2055 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic6 _ _ fact2044 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2056 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic7 _ _ _ fact2055 fact2046 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2057 : ¬(T2Space (sp39)) :=
  have _h4381 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4382 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic53 _ _ _ fact2056 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2058 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4386 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2038
  have _h4387 : Nonempty TopologyByExample.TwoLimitSequence := condition2039
  propLogic50 _ _ _ Shared03.fact1281 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2059 : ¬(TopologyByExample.DSpace (sp39)) :=
  have _h4389 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4390 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic50 _ _ _ fact2058 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2060 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  have _h4393 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4394 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic86 _ _ _ _ _ fact2052 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2061 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact2062 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic31 _ _ _ fact2061 fact2051 (fun _ _ ↦ «conditional_rule.sober-hyperconnected-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact2063 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  have _h4399 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4400 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic53 _ _ _ fact2062 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2064 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact2065 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact2064 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact2066 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h4405 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4406 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic53 _ _ _ fact2065 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2067 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4410 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2038
  have _h4411 : Nonempty TopologyByExample.TwoLimitSequence := condition2039
  propLogic86 _ _ _ _ _ Shared03.fact1898 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2068 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h4413 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4414 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic54 _ _ _ _ _ fact2067 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2069 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4418 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2038
  have _h4419 : Nonempty TopologyByExample.TwoLimitSequence := condition2039
  propLogic50 _ _ _ Shared03.fact1280 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2070 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h4421 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4422 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic50 _ _ _ fact2069 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2071 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4426 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2038
  have _h4427 : Nonempty TopologyByExample.TwoLimitSequence := condition2039
  propLogic53 _ _ _ Shared03.fact1892 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2072 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h4429 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4430 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic50 _ _ _ fact2071 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2073 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic33 _ _ _ Shared03.fact1267 Shared03.fact1271 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2074 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic9 _ _ fact2049 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2075 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic33 _ _ _ fact2073 fact2074 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2076 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact2045 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2077 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact2076 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2078 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact2077 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2079 : ¬(CompactSpace (sp39)) :=
  have _h4445 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4446 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic53 _ _ _ fact2078 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2080 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic33 _ _ _ Shared03.fact1266 Shared03.fact1270 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2081 : LocallyCompactSpace (sp39) :=
  propLogic33 _ _ _ fact2080 fact2049 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2082 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4454 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2038
  have _h4455 : Nonempty TopologyByExample.TwoLimitSequence := condition2039
  propLogic50 _ _ _ Shared03.fact1279 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2083 : ¬(PrespectralSpace (sp39)) :=
  have _h4457 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4458 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic50 _ _ _ fact2082 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2084 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4462 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition2038
  have _h4463 : Nonempty TopologyByExample.TwoLimitSequence := condition2039
  propLogic85 _ _ _ _ _ Shared03.fact1894 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2085 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h4465 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4466 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic98 _ _ _ _ _ fact2084 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2086 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact2078 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2087 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h4471 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4472 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic53 _ _ _ fact2086 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2088 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic6 _ _ fact2061 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact2089 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic25 _ _ _ fact2088 fact2064 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact2090 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h4479 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4480 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic53 _ _ _ fact2089 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2091 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_anticompactSpace
private theorem fact2092 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact2091 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact2093 : ¬(Finite (sp39)) :=
  have _h4485 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4486 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic53 _ _ _ fact2092 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2094 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic33 _ _ _ Shared03.fact1273 Shared03.fact1276 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2095 : Countable (sp39) :=
  propLogic33 _ _ _ fact2094 fact2044 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2096 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic33 _ _ _ Shared03.fact1285 Shared03.fact1287 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2097 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact2098 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic9 _ _ fact2097 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact2099 : FirstCountableTopology (sp39) :=
  propLogic33 _ _ _ fact2096 fact2098 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2100 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic33 _ _ _ Shared03.fact1284 Shared03.fact1275 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2101 : SecondCountableTopology (sp39) :=
  propLogic33 _ _ _ fact2100 fact2097 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2102 : ¬(BaireSpace (sp39)) :=
  have _h4503 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2041
  have _h4504 : Nonempty TopologyByExample.Gao.Space := condition2042
  propLogic92 _ _ _ _ _ _ _ fact2051 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2103 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic33 _ _ _ Shared03.fact1295 Shared03.fact1298 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact2104 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact2105 : T0Space (sp39) :=
  propLogic33 _ _ _ fact2103 fact2104 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact2106 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic50 _ _ _ fact2043 («conditional_rule.sum-t-d» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2107 : ¬(T1Space (sp13)) :=
  propLogic50 _ _ _ fact2048 («conditional_rule.sum-t1» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2108 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic53 _ _ _ Shared00.fact533 («conditional_rule.sum-kc-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2109 : ¬(T2Space (sp13)) :=
  propLogic53 _ _ _ Shared00.fact539 («conditional_rule.sum-t2» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2110 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic50 _ _ _ fact2059 («conditional_rule.sum-d-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2111 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic53 _ _ _ Shared03.fact757 («conditional_rule.sum-well-filtered» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2112 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic53 _ _ _ Shared03.fact749 («conditional_rule.sum-sober» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2113 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic53 _ _ _ Shared00.fact510 («conditional_rule.sum-alexandrov» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2114 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic53 _ _ _ Shared00.fact535 («conditional_rule.sum-scott» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2115 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic53 _ _ _ Shared00.fact512 («conditional_rule.sum-b-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2116 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic53 _ _ _ Shared00.fact511 («conditional_rule.sum-c-space» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2117 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic87 _ _ _ fact2075 Shared03.fact736 («conditional_rule.sum-core-compact» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2118 : ¬(CompactSpace (sp13)) :=
  propLogic53 _ _ _ Shared02.fact491 («conditional_rule.sum-compact» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2119 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic53 _ _ _ Shared03.fact739 («conditional_rule.sum-locally-compact» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2120 : ¬(PrespectralSpace (sp13)) :=
  propLogic53 _ _ _ Shared02.fact486 («conditional_rule.sum-compact-open-basis» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2121 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic53 _ _ _ Shared03.fact740 («conditional_rule.sum-coherent» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2122 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic53 _ _ _ Shared00.fact534 («conditional_rule.sum-noetherian» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2123 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic53 _ _ _ Shared00.fact541 («conditional_rule.sum-zero-dimensional» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2124 : ¬(Finite (sp13)) :=
  propLogic53 _ _ _ Shared02.fact492 («conditional_rule.sum-finite» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2125 : Countable (sp13) :=
  propLogic87 _ _ _ fact2095 Shared03.fact724 («conditional_rule.sum-countable» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2126 : FirstCountableTopology (sp13) :=
  propLogic87 _ _ _ fact2099 Shared03.fact735 («conditional_rule.sum-first-countable» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2127 : SecondCountableTopology (sp13) :=
  propLogic87 _ _ _ fact2101 Shared03.fact734 («conditional_rule.sum-second-countable» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2128 : ¬(BaireSpace (sp13)) :=
  propLogic53 _ _ _ Shared03.fact732 («conditional_rule.sum-baire» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2129 : T0Space (sp13) :=
  propLogic87 _ _ _ fact2105 Shared03.fact753 («conditional_rule.sum-t0» (X := (sp39)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact2130 : T1Space (sp16) :=
  propLogic16 _ _ fact274 («conditional_rule.alexandroff-duplicate-t1» (X := (sp49)))
private theorem fact2131 : TopologyByExample.TDSpace (sp16) :=
  propLogic9 _ _ fact2130 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp16)))
private theorem fact2132 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic18 _ _ fact275 («conditional_rule.alexandroff-duplicate-kc-space» (X := (sp49)))
private theorem fact2133 : ¬(T2Space (sp16)) :=
  propLogic18 _ _ fact276 («conditional_rule.alexandroff-duplicate-t2» (X := (sp49)))
private theorem fact2134 : TopologyByExample.DSpace (sp16) :=
  propLogic9 _ _ fact2130 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact2135 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic16 _ _ fact278 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (sp49)))
private theorem fact2136 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic15 _ _ fact279 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (sp49)))
private theorem fact2137 : ¬(FirstCountableTopology (sp16)) :=
  propLogic138 _ _ _ fact293 («conditional_rule.alexandroff-duplicate-first-countable» (X := (sp49)))
private theorem fact2138 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic1 _ _ fact2137 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp16)))
private theorem fact2139 : Countable (sp16) :=
  propLogic16 _ _ fact292 («conditional_rule.alexandroff-duplicate-countable» (X := (sp49)))
private theorem fact2140 : ¬(SequentialSpace (sp49)) :=
  propLogic53 _ _ _ Shared03.fact529 («conditional_rule.sum-sequential» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact2141 : ¬(SequentialSpace (sp16)) :=
  propLogic18 _ _ fact2140 («conditional_rule.alexandroff-duplicate-sequential» (X := (sp49)))
private theorem fact2142 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic14 _ _ _ fact2139 fact2141 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (sp16)))
private theorem fact2143 : ¬(PrespectralSpace (sp16)) :=
  propLogic18 _ _ fact287 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (sp49)))
private theorem fact2144 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic1 _ _ fact2143 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp16)))
private theorem fact2145 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic18 _ _ fact286 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (sp49)))
private theorem fact2146 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic1 _ _ fact2145 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp16)))
private theorem fact2147 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic18 _ _ fact284 («conditional_rule.alexandroff-duplicate-core-compact» (X := (sp49)))
private theorem fact2148 : ¬(CompactSpace (sp16)) :=
  propLogic18 _ _ fact285 («conditional_rule.alexandroff-duplicate-compact» (X := (sp49)))
private theorem fact2149 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic15 _ _ fact288 («conditional_rule.alexandroff-duplicate-coherent» (X := (sp49)))
private theorem fact2150 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic3 _ _ fact2148 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp16)))
private theorem fact2151 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic18 _ _ fact290 («conditional_rule.alexandroff-duplicate-zero-dimensional» (X := (sp49)))
private theorem fact2152 : ¬(Finite (sp16)) :=
  propLogic18 _ _ fact291 («conditional_rule.alexandroff-duplicate-finite» (X := (sp49)))
private theorem fact2153 : ¬(SecondCountableTopology (sp16)) :=
  propLogic3 _ _ fact2137 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp16)))
private theorem fact2154 : BaireSpace (sp16) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (sp49)))
private theorem fact2155 : T0Space (sp16) :=
  propLogic16 _ _ fact296 («conditional_rule.alexandroff-duplicate-t0» (X := (sp49)))
private theorem fact2156 : TopologyByExample.ScottTopologySpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2157 : ¬(FirstCountableTopology TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_firstCountableTopology
private theorem fact2158 : ¬(AlexandrovDiscrete TopologyByExample.HeDcpo) :=
  propLogic1 _ _ fact2157 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2159 : ¬(TopologyByExample.TDSpace TopologyByExample.HeDcpo) :=
  propLogic31 _ _ _ fact2156 fact2158 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HeDcpo)))
private theorem fact2160 : ∀ s : Set TopologyByExample.HeDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s) := TopologyByExample.HeDcpo.limitPointCompact
private theorem fact2161 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_countablyMetacompactSpace
private theorem fact2162 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2161 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2163 : ¬(CountablyCompactSpace TopologyByExample.HeDcpo) :=
  propLogic1 _ _ fact2162 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2164 : ¬(T1Space TopologyByExample.HeDcpo) :=
  propLogic31 _ _ _ fact2160 fact2163 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.HeDcpo)) (h2 := h2))
private theorem fact2165 : ¬(TopologyByExample.CoherentSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_coherentSpace
private theorem fact2166 : ¬(TopologyByExample.KCSpace TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2165 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HeDcpo)))
private theorem fact2167 : TopologicalSpace.SeparableSpace TopologyByExample.HeDcpo := TopologyByExample.HeDcpo.separableSpace
private theorem fact2168 : ¬(Cardinal.mk TopologyByExample.HeDcpo ≤ 2 ^ Cardinal.continuum) := TopologyByExample.HeDcpo.not_cardinalityAtMostPowerContinuum
private theorem fact2169 : ¬(T2Space TopologyByExample.HeDcpo) :=
  propLogic7 _ _ _ fact2167 fact2168 (fun _ _ ↦ «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.HeDcpo)))
private theorem fact2170 : TopologyByExample.DSpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2171 : LocallyCompactSpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2172 : ¬(BaireSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_baireSpace
private theorem fact2173 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HeDcpo) :=
  propLogic7 _ _ _ fact2171 fact2172 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.HeDcpo)))
private theorem fact2174 : ¬(TopologyByExample.SoberSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_soberSpace
private theorem fact2175 : ¬(TopologyByExample.CSpace TopologyByExample.HeDcpo) :=
  propLogic17 _ _ _ fact2170 fact2174 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2176 : ¬(TopologyByExample.BSpace TopologyByExample.HeDcpo) :=
  propLogic1 _ _ fact2175 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2177 : TopologyByExample.CoreCompactSpace TopologyByExample.HeDcpo :=
  propLogic9 _ _ fact2171 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2178 : ¬(CompactSpace TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_compactSpace
private theorem fact2179 : ¬(PrespectralSpace TopologyByExample.HeDcpo) :=
  propLogic136 _ _ _ _ fact2156 fact2170 fact2174 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2180 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2178 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2181 : PreirreducibleSpace TopologyByExample.HeDcpo := inferInstance
private theorem fact2182 : LocallyConnectedSpace TopologyByExample.HeDcpo :=
  propLogic6 _ _ fact2181 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.HeDcpo)))
private theorem fact2183 : ¬(SecondCountableTopology TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2157 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2184 : ¬(ZeroDimensionalSpace TopologyByExample.HeDcpo) :=
  propLogic13 _ _ _ _ fact2182 fact2167 fact2183 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2185 : ¬(Finite TopologyByExample.HeDcpo) :=
  propLogic3 _ _ fact2178 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2186 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HeDcpo) := TopologyByExample.HeDcpo.not_hasCountableDispersionSet
private theorem fact2187 : ¬(Countable TopologyByExample.HeDcpo) :=
  propLogic1 _ _ fact2186 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.HeDcpo)))
private theorem fact2188 : T0Space TopologyByExample.HeDcpo :=
  propLogic6 _ _ fact2170 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.HeDcpo)))
private theorem fact2189 : ¬(TopologyByExample.TDSpace (sp82)) :=
  propLogic18 _ _ fact2159 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HeDcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2190 : Nonempty TopologyByExample.HeDcpo := by
  have h4651 : Nonempty TopologyByExample.HeDcpo := inferInstance
  exact h4651
private theorem fact2191 : ¬(T1Space (sp82)) :=
  have _h4652 : Nonempty TopologyByExample.HeDcpo := condition2190
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HeDcpo)))
private theorem fact2192 : ¬(TopologyByExample.KCSpace (sp82)) :=
  have _h4655 : Nonempty TopologyByExample.HeDcpo := condition2190
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2193 : ¬(T2Space (sp82)) :=
  have _h4658 : Nonempty TopologyByExample.HeDcpo := condition2190
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HeDcpo)))
private theorem fact2194 : TopologyByExample.DSpace (sp82) :=
  propLogic16 _ _ fact2170 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2195 : ¬(TopologyByExample.WellFilteredSpace (sp82)) :=
  propLogic18 _ _ fact2173 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HeDcpo)))
private theorem fact2196 : ¬(TopologyByExample.SoberSpace (sp82)) :=
  propLogic18 _ _ fact2174 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2197 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic18 _ _ fact2158 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HeDcpo)))
private theorem fact2198 : TopologyByExample.ScottTopologySpace (sp82) :=
  propLogic16 _ _ fact2156 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HeDcpo)))
private theorem fact2199 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic18 _ _ fact2176 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2200 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic18 _ _ fact2175 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2201 : TopologyByExample.CoreCompactSpace (sp82) :=
  propLogic16 _ _ fact2177 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2202 : CompactSpace (sp82) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2203 : LocallyCompactSpace (sp82) :=
  propLogic16 _ _ fact2171 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2204 : ¬(PrespectralSpace (sp82)) :=
  propLogic18 _ _ fact2179 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HeDcpo)))
private theorem fact2205 : ¬(TopologyByExample.CoherentSpace (sp82)) :=
  propLogic18 _ _ fact2165 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HeDcpo)))
private theorem fact2206 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic18 _ _ fact2180 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HeDcpo)))
private theorem fact2207 : ¬(ZeroDimensionalSpace (sp82)) :=
  have _h4687 : Nonempty TopologyByExample.HeDcpo := condition2190
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HeDcpo)))
private theorem fact2208 : ¬(Finite (sp82)) :=
  propLogic18 _ _ fact2185 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HeDcpo)))
private theorem fact2209 : ¬(Countable (sp82)) :=
  propLogic18 _ _ fact2187 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2210 : ¬(FirstCountableTopology (sp82)) :=
  propLogic18 _ _ fact2157 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2211 : ¬(SecondCountableTopology (sp82)) :=
  propLogic18 _ _ fact2183 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2212 : ¬(BaireSpace (sp82)) :=
  propLogic18 _ _ fact2172 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HeDcpo)))
private theorem fact2213 : T0Space (sp82) :=
  propLogic16 _ _ fact2188 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HeDcpo)))
private theorem fact2214 : ¬(TopologyByExample.TDSpace (sp80)) :=
  propLogic10 _ _ fact2159 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HeDcpo)))
private theorem fact2215 : ¬(T1Space (sp80)) :=
  have _h4704 : Nonempty TopologyByExample.HeDcpo := condition2190
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HeDcpo)))
private theorem fact2216 : ¬(TopologyByExample.KCSpace (sp80)) :=
  have _h4707 : Nonempty TopologyByExample.HeDcpo := condition2190
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2217 : ¬(T2Space (sp80)) :=
  have _h4710 : Nonempty TopologyByExample.HeDcpo := condition2190
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HeDcpo)))
private theorem fact2218 : TopologyByExample.DSpace (sp80) :=
  propLogic2 _ _ fact2170 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2219 : ¬(TopologyByExample.WellFilteredSpace (sp80)) :=
  propLogic10 _ _ fact2173 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HeDcpo)))
private theorem fact2220 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic10 _ _ fact2174 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HeDcpo)))
private theorem fact2221 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic12 _ _ fact2158 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HeDcpo)))
private theorem fact2222 : TopologyByExample.ScottTopologySpace (sp80) :=
  propLogic40 _ _ _ fact2156 fact2170 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HeDcpo)))
private theorem fact2223 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic10 _ _ fact2176 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2224 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic10 _ _ fact2175 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HeDcpo)))
private theorem fact2225 : TopologyByExample.CoreCompactSpace (sp80) :=
  propLogic2 _ _ fact2177 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2226 : ¬(CompactSpace (sp80)) :=
  propLogic10 _ _ fact2178 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2227 : LocallyCompactSpace (sp80) :=
  propLogic2 _ _ fact2171 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HeDcpo)))
private theorem fact2228 : ¬(PrespectralSpace (sp80)) :=
  propLogic10 _ _ fact2179 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HeDcpo)))
private theorem fact2229 : ¬(TopologyByExample.CoherentSpace (sp80)) :=
  propLogic10 _ _ fact2165 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HeDcpo)))
private theorem fact2230 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic10 _ _ fact2180 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HeDcpo)))
private theorem fact2231 : ¬(ZeroDimensionalSpace (sp80)) :=
  have _h4739 : Nonempty TopologyByExample.HeDcpo := condition2190
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HeDcpo)))
private theorem fact2232 : ¬(Finite (sp80)) :=
  propLogic10 _ _ fact2185 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HeDcpo)))
private theorem fact2233 : ¬(Countable (sp80)) :=
  propLogic10 _ _ fact2187 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2234 : ¬(FirstCountableTopology (sp80)) :=
  propLogic10 _ _ fact2157 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2235 : ¬(SecondCountableTopology (sp80)) :=
  propLogic10 _ _ fact2183 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2236 : BaireSpace (sp80) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HeDcpo)))
private theorem fact2237 : T0Space (sp80) :=
  propLogic2 _ _ fact2188 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HeDcpo)))
private theorem fact2238 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic18 _ _ fact2214 («conditional_rule.open-extension-t-d» (X := (sp80)))
private theorem fact2239 : ¬(T1Space (sp60)) :=
  propLogic3 _ _ fact2238 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp60)))
private theorem fact2240 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic18 _ _ fact2229 («conditional_rule.open-extension-coherent» (X := (sp80)))
private theorem fact2241 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic3 _ _ fact2240 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp60)))
private theorem fact2242 : TopologicalSpace.SeparableSpace (sp80) :=
  propLogic5 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.HeDcpo)))
private theorem fact2243 : TopologicalSpace.SeparableSpace (sp60) :=
  propLogic16 _ _ fact2242 («conditional_rule.open-extension-separable» (X := (sp80)))
private theorem fact2244 : ¬(Cardinal.mk (sp80) ≤ 2 ^ Cardinal.continuum) :=
  propLogic10 _ _ fact2168 («conditional_rule.closed-extension-cardinality-at-most-2-to-c» (X := (TopologyByExample.HeDcpo)))
private theorem fact2245 : ¬(Cardinal.mk (sp60) ≤ 2 ^ Cardinal.continuum) :=
  propLogic18 _ _ fact2244 («conditional_rule.open-extension-cardinality-at-most-2-to-c» (X := (sp80)))
private theorem fact2246 : ¬(T2Space (sp60)) :=
  propLogic7 _ _ _ fact2243 fact2245 (fun _ _ ↦ «conditional_rule.separable-t2-implies-cardinality-at-most-2-to-c» (X := (sp60)))
private theorem fact2247 : TopologyByExample.DSpace (sp60) :=
  propLogic16 _ _ fact2218 («conditional_rule.open-extension-d-space» (X := (sp80)))
private theorem fact2248 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic18 _ _ fact2219 («conditional_rule.open-extension-well-filtered» (X := (sp80)))
private theorem fact2249 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic18 _ _ fact2220 («conditional_rule.open-extension-sober» (X := (sp80)))
private theorem fact2250 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic18 _ _ fact2221 («conditional_rule.open-extension-alexandrov» (X := (sp80)))
private theorem fact2251 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic16 _ _ fact2222 («conditional_rule.open-extension-scott» (X := (sp80)))
private theorem fact2252 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic18 _ _ fact2223 («conditional_rule.open-extension-b-space» (X := (sp80)))
private theorem fact2253 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic18 _ _ fact2224 («conditional_rule.open-extension-c-space» (X := (sp80)))
private theorem fact2254 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic16 _ _ fact2225 («conditional_rule.open-extension-core-compact» (X := (sp80)))
private theorem fact2255 : CompactSpace (sp60) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp80)))
private theorem fact2256 : LocallyCompactSpace (sp60) :=
  propLogic16 _ _ fact2227 («conditional_rule.open-extension-locally-compact» (X := (sp80)))
private theorem fact2257 : ¬(PrespectralSpace (sp60)) :=
  propLogic18 _ _ fact2228 («conditional_rule.open-extension-compact-open-basis» (X := (sp80)))
private theorem fact2258 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic18 _ _ fact2230 («conditional_rule.open-extension-noetherian» (X := (sp80)))
private theorem fact2259 : LocallyPathConnectedSpace (sp80) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.HeDcpo)))
private theorem fact2260 : LocallyConnectedSpace (sp80) :=
  propLogic9 _ _ fact2259 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp80)))
private theorem fact2261 : LocallyConnectedSpace (sp60) :=
  propLogic16 _ _ fact2260 («conditional_rule.open-extension-locally-connected» (X := (sp80)))
private theorem fact2262 : ¬(SecondCountableTopology (sp60)) :=
  propLogic18 _ _ fact2235 («conditional_rule.open-extension-second-countable» (X := (sp80)))
private theorem fact2263 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic13 _ _ _ _ fact2261 fact2243 fact2262 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp60)))
private theorem fact2264 : ¬(Finite (sp60)) :=
  propLogic18 _ _ fact2232 («conditional_rule.open-extension-finite» (X := (sp80)))
private theorem fact2265 : ¬(Countable (sp60)) :=
  propLogic18 _ _ fact2233 («conditional_rule.open-extension-countable» (X := (sp80)))
private theorem fact2266 : ¬(FirstCountableTopology (sp60)) :=
  propLogic18 _ _ fact2234 («conditional_rule.open-extension-first-countable» (X := (sp80)))
private theorem fact2267 : BaireSpace (sp60) :=
  propLogic16 _ _ fact2236 («conditional_rule.open-extension-baire» (X := (sp80)))
private theorem fact2268 : T0Space (sp60) :=
  propLogic16 _ _ fact2237 («conditional_rule.open-extension-t0» (X := (sp80)))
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
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact792, fact348, fact349, fact350, Shared03.fact776, Shared03.fact798, Shared03.fact790, Shared03.fact759, Shared03.fact786, Shared03.fact761, Shared03.fact763, Shared03.fact772, Shared00.fact1594, Shared03.fact782, Shared03.fact770, Shared03.fact767, Shared03.fact784, fact351, Shared03.fact778, Shared03.fact774, Shared03.fact780, Shared03.fact788, fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false Shared03.fact792) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true Shared03.fact776) (dec_true Shared03.fact798) (dec_false Shared03.fact790) (dec_false Shared03.fact759) (dec_false Shared03.fact786) (dec_false Shared03.fact761) (dec_false Shared03.fact763) (dec_false Shared03.fact772) (dec_false Shared00.fact1594) (dec_false Shared03.fact782) (dec_false Shared03.fact770) (dec_true Shared03.fact767) (dec_false Shared03.fact784) (dec_false fact351) (dec_false Shared03.fact778) (dec_true Shared03.fact774) (dec_false Shared03.fact780) (dec_false Shared03.fact788) (dec_false fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact794, realises171⟩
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
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨Shared03.fact793, fact379, fact380, fact381, Shared03.fact777, Shared03.fact799, Shared03.fact791, Shared03.fact760, Shared03.fact787, Shared03.fact762, Shared03.fact764, Shared03.fact773, Shared03.fact769, Shared03.fact783, Shared03.fact771, Shared03.fact768, Shared03.fact785, fact382, Shared03.fact779, Shared03.fact775, Shared03.fact781, Shared03.fact789, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false Shared03.fact793) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true Shared03.fact777) (dec_true Shared03.fact799) (dec_false Shared03.fact791) (dec_false Shared03.fact760) (dec_false Shared03.fact787) (dec_false Shared03.fact762) (dec_false Shared03.fact764) (dec_false Shared03.fact773) (dec_true Shared03.fact769) (dec_false Shared03.fact783) (dec_false Shared03.fact771) (dec_true Shared03.fact768) (dec_false Shared03.fact785) (dec_false fact382) (dec_false Shared03.fact779) (dec_true Shared03.fact775) (dec_false Shared03.fact781) (dec_false Shared03.fact789) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, Shared03.fact795, realises187⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact397, fact405, fact413, fact417, fact420, fact423, fact424, fact425, fact426, fact428, fact429, fact433, fact434, fact436, fact441, fact442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact397) (dec_false fact405) (dec_false fact413) (dec_false fact417) (dec_false fact420) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_false fact433) (dec_false fact434) (dec_true fact436) (dec_false fact441) (dec_false fact442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact444, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact468, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact469, fact470, fact471, fact472, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact485, fact487, fact489, fact491, fact493, fact495, fact496, fact497, fact499, fact501, fact503, fact504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact499) (dec_true fact501) (dec_false fact503) (dec_false fact504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact506, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact530, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact531) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_true fact551) (dec_false fact552) (dec_false fact553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact554, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact555, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact555) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_false fact577) (dec_false fact578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact579, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact580, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact580) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_true fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_false fact602) (dec_false fact603)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact604, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact605, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact605) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_true fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627) (dec_false fact628) (dec_false fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact630, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact631, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact631) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_false fact653) (dec_false fact654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact655, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact656, fact657, fact658, fact659, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact669, fact671, fact673, fact676, fact678, fact680, fact681, fact682, fact684, fact686, fact688, fact689⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact669) (dec_true fact671) (dec_true fact673) (dec_false fact676) (dec_false fact678) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact684) (dec_true fact686) (dec_false fact688) (dec_false fact689)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact691, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_true fact703) (dec_true fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact715, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared00.fact1445, Shared00.fact1448, fact716, fact717, Shared00.fact1438, fact718, fact719, fact720, fact721, fact722, fact723, Shared00.fact1432, Shared00.fact1426, fact724, fact725, fact726, fact727, fact728, fact729, Shared00.fact1435, Shared00.fact1440, Shared00.fact1443, fact730⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true Shared00.fact1445) (dec_true Shared00.fact1448) (dec_false fact716) (dec_false fact717) (dec_true Shared00.fact1438) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true Shared00.fact1432) (dec_true Shared00.fact1426) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false Shared00.fact1435) (dec_true Shared00.fact1440) (dec_false Shared00.fact1443) (dec_false fact730)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared00.fact1447, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752) (dec_false fact753) (dec_false fact754)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact755, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_true fact776) (dec_false fact777) (dec_false fact778)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact779, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_true fact800) (dec_false fact801) (dec_false fact802)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact803, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact827, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact828) (dec_true fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact851, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact852, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact852) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact876, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact877, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact877) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_false fact899) (dec_false fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact901, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact902, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact902) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact926, realises275⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_true fact939) (dec_true fact940) (dec_false fact941) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_false fact949) (dec_false fact950)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact951, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact952) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_true fact964) (dec_true fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact975, realises291⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact979, fact982, fact983, fact984, fact986, fact989, fact991, fact994, fact996, fact999, fact1000, fact1003, fact1007, fact1008, fact1014, fact1015, fact1017, fact1018, fact1021, fact1024, fact1025, fact1026, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact979) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact986) (dec_true fact989) (dec_true fact991) (dec_false fact994) (dec_false fact996) (dec_false fact999) (dec_false fact1000) (dec_true fact1003) (dec_false fact1007) (dec_true fact1008) (dec_false fact1014) (dec_false fact1015) (dec_false fact1017) (dec_false fact1018) (dec_false fact1021) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1032, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_true fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_true fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact1057, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact978, fact977, fact987, fact976, fact985, fact988, fact990, fact993, fact995, fact998, fact997, fact1002, fact1006, fact1001, fact1013, fact1048, fact1016, fact1012, fact1020, fact1023, fact992, fact1019, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact978) (dec_true fact977) (dec_true fact987) (dec_true fact976) (dec_true fact985) (dec_true fact988) (dec_true fact990) (dec_false fact993) (dec_false fact995) (dec_false fact998) (dec_false fact997) (dec_true fact1002) (dec_false fact1006) (dec_true fact1001) (dec_false fact1013) (dec_true fact1048) (dec_false fact1016) (dec_false fact1012) (dec_false fact1020) (dec_false fact1023) (dec_false fact992) (dec_false fact1019) (dec_true fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact1031, realises616⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1081, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_true fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1105, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1106, fact1107, fact1109, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1108, fact1125, fact1132, fact1133, fact1134, fact1130, fact1135, fact1136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1106) (dec_false fact1107) (dec_false fact1109) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1108) (dec_false fact1125) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1130) (dec_false fact1135) (dec_true fact1136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1137, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1138, fact1147, fact1149, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1148, fact1165, fact1168, fact1169, fact1139, fact1145, fact1170, fact1171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1138) (dec_false fact1147) (dec_false fact1149) (dec_false fact1153) (dec_true fact1154) (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1148) (dec_false fact1165) (dec_false fact1168) (dec_false fact1169) (dec_true fact1139) (dec_false fact1145) (dec_false fact1170) (dec_true fact1171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1172, realises689⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_false fact1194) (dec_true fact1195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1196, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_false fact1218) (dec_true fact1220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1221, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1242) (dec_false fact1243) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1245, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_true fact1268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1269, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1270, fact1271, fact1272, fact1273, fact1274, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_true fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_true fact1293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1294, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_true fact1299) (dec_true fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_false fact1316) (dec_true fact1317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1318, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1319, fact1320, fact1321, fact1322, fact474, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact484, fact486, fact488, fact490, fact492, fact494, fact1329, fact1330, fact498, fact500, fact502, fact1331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1319) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact474) (dec_true fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_false fact1329) (dec_false fact1330) (dec_false fact498) (dec_true fact500) (dec_false fact502) (dec_true fact1331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact505, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1332, fact1334, fact1336, fact1340, fact1333, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1335, fact1351, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1332) (dec_false fact1334) (dec_false fact1336) (dec_false fact1340) (dec_false fact1333) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1335) (dec_false fact1351) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1361, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1362, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1362) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_false fact1384) (dec_true fact1385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1386, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1387, fact1388, fact1390, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1389, fact1406, fact1411, fact1412, fact1413, fact1414, fact1410, fact1415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1387) (dec_false fact1388) (dec_false fact1390) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1389) (dec_false fact1406) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1410) (dec_true fact1415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1416, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1417, fact1433, fact1435, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1434, fact1450, fact1455, fact1456, fact1457, fact1458, fact1454, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1417) (dec_false fact1433) (dec_false fact1435) (dec_false fact1438) (dec_true fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1434) (dec_false fact1450) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_false fact1454) (dec_true fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1460, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1461, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1461) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_true fact1466) (dec_true fact1467) (dec_true fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_false fact1483) (dec_true fact1484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1485, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_false fact1507) (dec_true fact1508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1509, realises754⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1510, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1510) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_true fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_false fact1533) (dec_true fact1534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1535, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1536, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1536) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_true fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_true fact1559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1560, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1561, fact1562, fact1563, fact1564, fact1565, fact1567, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_true fact1567) (dec_true fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_true fact1587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1588, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1589, fact1590, fact1591, fact1592, fact660, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact668, fact670, fact672, fact675, fact677, fact679, fact1599, fact1600, fact683, fact685, fact687, fact1601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1589) (dec_true fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact660) (dec_true fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_true fact668) (dec_true fact670) (dec_true fact672) (dec_false fact675) (dec_false fact677) (dec_false fact679) (dec_false fact1599) (dec_false fact1600) (dec_false fact683) (dec_true fact685) (dec_false fact687) (dec_true fact1601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact690, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact1622) (dec_false fact1623) (dec_true fact1624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1625, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646) (dec_false fact1647) (dec_true fact1648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1649, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_true fact1670) (dec_false fact1671) (dec_true fact1672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1673, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_false fact1695) (dec_true fact1696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1697, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_true fact1718) (dec_false fact1719) (dec_true fact1720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1721, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_true fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_true fact1742) (dec_false fact1743) (dec_true fact1744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1745, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact403, fact402, fact406, fact401, fact473, fact1275, fact418, fact396, fact404, fact412, fact416, fact419, fact422, fact415, fact411, fact746, fact427, fact410, fact432, fact431, fact435, fact440, fact1219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact403) (dec_true fact402) (dec_true fact406) (dec_true fact401) (dec_true fact473) (dec_true fact1275) (dec_true fact418) (dec_false fact396) (dec_false fact404) (dec_false fact412) (dec_false fact416) (dec_false fact419) (dec_false fact422) (dec_false fact415) (dec_false fact411) (dec_true fact746) (dec_false fact427) (dec_false fact410) (dec_false fact432) (dec_false fact431) (dec_true fact435) (dec_false fact440) (dec_true fact1219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact443, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1746, fact1748, fact1750, fact1754, fact1747, fact1749, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1746) (dec_false fact1748) (dec_false fact1750) (dec_false fact1754) (dec_false fact1747) (dec_false fact1749) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_true fact1761) (dec_false fact1762) (dec_false fact1763) (dec_true fact1764) (dec_false fact1765) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_true fact1772) (dec_false fact1773) (dec_true fact1774)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1775, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1776, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1776) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_true fact1789) (dec_false fact1790) (dec_false fact1791) (dec_true fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_true fact1797) (dec_false fact1798) (dec_true fact1799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1800, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1801, fact1802, fact1804, fact1808, fact1809, fact1803, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1825, fact1826, fact1827, fact1828, fact1824, fact1829⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1801) (dec_false fact1802) (dec_false fact1804) (dec_false fact1808) (dec_true fact1809) (dec_false fact1803) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_false fact1814) (dec_false fact1815) (dec_true fact1816) (dec_false fact1817) (dec_false fact1818) (dec_true fact1819) (dec_false fact1820) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_true fact1828) (dec_false fact1824) (dec_true fact1829)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1830, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1831, fact1839, fact1841, fact1838, fact1842, fact1840, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1833, fact1852, fact1857, fact1858, fact1859, fact1832, fact1856, fact1834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1831) (dec_false fact1839) (dec_false fact1841) (dec_false fact1838) (dec_true fact1842) (dec_false fact1840) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_true fact1849) (dec_false fact1850) (dec_false fact1851) (dec_true fact1833) (dec_false fact1852) (dec_false fact1857) (dec_false fact1858) (dec_false fact1859) (dec_true fact1832) (dec_false fact1856) (dec_true fact1834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1860, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1861, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1861) (dec_false fact1863) (dec_false fact1864) (dec_false fact1865) (dec_true fact1866) (dec_true fact1867) (dec_true fact1868) (dec_false fact1869) (dec_false fact1870) (dec_false fact1871) (dec_false fact1872) (dec_false fact1873) (dec_true fact1874) (dec_false fact1875) (dec_false fact1876) (dec_true fact1877) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_false fact1881) (dec_true fact1882) (dec_false fact1883) (dec_true fact1884)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1885, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1886) (dec_false fact1887) (dec_false fact1888) (dec_false fact1889) (dec_true fact1890) (dec_true fact1891) (dec_true fact1892) (dec_false fact1893) (dec_false fact1894) (dec_false fact1895) (dec_false fact1896) (dec_false fact1897) (dec_true fact1898) (dec_false fact1899) (dec_false fact1900) (dec_true fact1901) (dec_false fact1902) (dec_false fact1903) (dec_false fact1904) (dec_false fact1905) (dec_true fact1906) (dec_false fact1907) (dec_true fact1908)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1909, realises823⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1910, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932, fact1933⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1910) (dec_false fact1912) (dec_false fact1913) (dec_false fact1914) (dec_true fact1915) (dec_false fact1916) (dec_false fact1917) (dec_false fact1918) (dec_false fact1919) (dec_false fact1920) (dec_false fact1921) (dec_true fact1922) (dec_true fact1923) (dec_true fact1924) (dec_false fact1925) (dec_true fact1926) (dec_false fact1927) (dec_false fact1928) (dec_false fact1929) (dec_false fact1930) (dec_true fact1931) (dec_false fact1932) (dec_true fact1933)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1934, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1935, fact1937, fact1938, fact1939, fact1940, fact1941, fact1942, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955, fact1956, fact1957, fact1958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1935) (dec_false fact1937) (dec_false fact1938) (dec_false fact1939) (dec_true fact1940) (dec_false fact1941) (dec_false fact1942) (dec_false fact1943) (dec_false fact1944) (dec_false fact1945) (dec_false fact1946) (dec_true fact1947) (dec_true fact1948) (dec_true fact1949) (dec_false fact1950) (dec_true fact1951) (dec_false fact1952) (dec_false fact1953) (dec_false fact1954) (dec_false fact1955) (dec_true fact1956) (dec_false fact1957) (dec_true fact1958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1959, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1960, fact1961, fact1962, fact1963, fact1964, fact1965, fact1966, fact1967, fact1968, fact1969, fact1970, fact1971, fact1972, fact1973, fact1974, fact1975, fact1976, fact1977, fact1978, fact1979, fact1980, fact1981, fact1982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1960) (dec_false fact1961) (dec_false fact1962) (dec_false fact1963) (dec_true fact1964) (dec_true fact1965) (dec_true fact1966) (dec_false fact1967) (dec_false fact1968) (dec_false fact1969) (dec_false fact1970) (dec_true fact1971) (dec_true fact1972) (dec_true fact1973) (dec_false fact1974) (dec_true fact1975) (dec_false fact1976) (dec_false fact1977) (dec_false fact1978) (dec_false fact1979) (dec_true fact1980) (dec_false fact1981) (dec_true fact1982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1983, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨Shared02.fact611, Shared02.fact604, Shared02.fact615, Shared02.fact603, Shared02.fact626, fact1566, fact1568, Shared02.fact610, Shared02.fact633, Shared02.fact613, Shared02.fact612, Shared02.fact625, Shared02.fact614, Shared02.fact624, Shared02.fact620, fact942, Shared02.fact632, Shared02.fact619, Shared02.fact629, Shared02.fact608, Shared02.fact630, Shared02.fact628, fact1586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true Shared02.fact611) (dec_true Shared02.fact604) (dec_true Shared02.fact615) (dec_true Shared02.fact603) (dec_true Shared02.fact626) (dec_true fact1566) (dec_true fact1568) (dec_false Shared02.fact610) (dec_false Shared02.fact633) (dec_false Shared02.fact613) (dec_false Shared02.fact612) (dec_true Shared02.fact625) (dec_true Shared02.fact614) (dec_true Shared02.fact624) (dec_false Shared02.fact620) (dec_true fact942) (dec_false Shared02.fact632) (dec_false Shared02.fact619) (dec_false Shared02.fact629) (dec_false Shared02.fact608) (dec_true Shared02.fact630) (dec_false Shared02.fact628) (dec_true fact1586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, Shared02.fact616, realises843⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1984, fact1986, fact1987, fact1988, fact1989, fact1990, fact1991, fact1992, fact1993, fact1994, fact1995, fact1996, fact1997, fact1998, fact1999, fact2000, fact2001, fact2002, fact2003, fact2004, fact2005, fact2006, fact2007⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1984) (dec_false fact1986) (dec_false fact1987) (dec_false fact1988) (dec_false fact1989) (dec_false fact1990) (dec_false fact1991) (dec_false fact1992) (dec_false fact1993) (dec_false fact1994) (dec_false fact1995) (dec_true fact1996) (dec_false fact1997) (dec_false fact1998) (dec_false fact1999) (dec_true fact2000) (dec_false fact2001) (dec_false fact2002) (dec_false fact2003) (dec_false fact2004) (dec_true fact2005) (dec_true fact2006) (dec_true fact2007)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact2008, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact2009, fact2011, fact2013, fact2017, fact2010, fact2012, fact2018, fact2019, fact2020, fact2021, fact2022, fact2023, fact2024, fact2025, fact2026, fact2027, fact2028, fact2031, fact2032, fact2033, fact2034, fact2035, fact2036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact2009) (dec_false fact2011) (dec_false fact2013) (dec_false fact2017) (dec_false fact2010) (dec_false fact2012) (dec_false fact2018) (dec_false fact2019) (dec_false fact2020) (dec_false fact2021) (dec_false fact2022) (dec_true fact2023) (dec_true fact2024) (dec_false fact2025) (dec_false fact2026) (dec_true fact2027) (dec_false fact2028) (dec_false fact2031) (dec_false fact2032) (dec_false fact2033) (dec_true fact2034) (dec_true fact2035) (dec_true fact2036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact2037, realises965⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact2043, fact2048, fact2054, fact2057, fact2059, fact2060, fact2063, fact2066, fact2068, fact2070, fact2072, fact2075, fact2079, fact2081, fact2083, fact2085, fact2087, fact2090, fact2093, fact2095, fact2099, fact2101, fact2102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact2043) (dec_false fact2048) (dec_false fact2054) (dec_false fact2057) (dec_false fact2059) (dec_false fact2060) (dec_false fact2063) (dec_false fact2066) (dec_false fact2068) (dec_false fact2070) (dec_false fact2072) (dec_true fact2075) (dec_false fact2079) (dec_true fact2081) (dec_false fact2083) (dec_false fact2085) (dec_false fact2087) (dec_false fact2090) (dec_false fact2093) (dec_true fact2095) (dec_true fact2099) (dec_true fact2101) (dec_false fact2102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact2105, realises1123⟩
-- 00000000000100000001110: sum(product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1273 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact2106, fact2107, fact2108, fact2109, fact2110, fact2111, fact2112, fact2113, fact2114, fact2115, fact2116, fact2117, fact2118, fact2119, fact2120, fact2121, fact2122, fact2123, fact2124, fact2125, fact2126, fact2127, fact2128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1273 : Core.studyRow ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  Core.mk_realises 3672064 (dec_false fact2106) (dec_false fact2107) (dec_false fact2108) (dec_false fact2109) (dec_false fact2110) (dec_false fact2111) (dec_false fact2112) (dec_false fact2113) (dec_false fact2114) (dec_false fact2115) (dec_false fact2116) (dec_true fact2117) (dec_false fact2118) (dec_false fact2119) (dec_false fact2120) (dec_false fact2121) (dec_false fact2122) (dec_false fact2123) (dec_false fact2124) (dec_true fact2125) (dec_true fact2126) (dec_true fact2127) (dec_false fact2128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact2129, realises1273⟩
-- 11001100000000000001001: alexandroff-duplicate(sum(two-limit-sequence, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1355 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact2131, fact2130, fact2132, fact2133, fact2134, fact2135, fact2136, fact2138, fact2142, fact2144, fact2146, fact2147, fact2148, fact2145, fact2143, fact2149, fact2150, fact2151, fact2152, fact2139, fact2137, fact2153, fact2154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1355 : Core.studyRow (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718643 : Nat).testBit i.val) :=
  Core.mk_realises 4718643 (dec_true fact2131) (dec_true fact2130) (dec_false fact2132) (dec_false fact2133) (dec_true fact2134) (dec_true fact2135) (dec_false fact2136) (dec_false fact2138) (dec_false fact2142) (dec_false fact2144) (dec_false fact2146) (dec_false fact2147) (dec_false fact2148) (dec_false fact2145) (dec_false fact2143) (dec_false fact2149) (dec_false fact2150) (dec_false fact2151) (dec_false fact2152) (dec_true fact2139) (dec_false fact2137) (dec_false fact2153) (dec_true fact2154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718643 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact2155, realises1355⟩
-- 00001000100101000000000: he-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1422 : (¬(TopologyByExample.TDSpace TopologyByExample.HeDcpo)) ∧ (¬(T1Space TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HeDcpo)) ∧ (¬(T2Space TopologyByExample.HeDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.HeDcpo) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HeDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HeDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.HeDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HeDcpo)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HeDcpo) ∧ (¬(CompactSpace TopologyByExample.HeDcpo)) ∧ (LocallyCompactSpace TopologyByExample.HeDcpo) ∧ (¬(PrespectralSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.HeDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HeDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HeDcpo)) ∧ (¬(Finite TopologyByExample.HeDcpo)) ∧ (¬(Countable TopologyByExample.HeDcpo)) ∧ (¬(FirstCountableTopology TopologyByExample.HeDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.HeDcpo)) ∧ (¬(BaireSpace TopologyByExample.HeDcpo)) := ⟨fact2159, fact2164, fact2166, fact2169, fact2170, fact2173, fact2174, fact2158, fact2156, fact2176, fact2175, fact2177, fact2178, fact2171, fact2179, fact2165, fact2180, fact2184, fact2185, fact2187, fact2157, fact2183, fact2172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1422 : Core.studyRow (TopologyByExample.HeDcpo) = (fun i ↦ (10512 : Nat).testBit i.val) :=
  Core.mk_realises 10512 (dec_false fact2159) (dec_false fact2164) (dec_false fact2166) (dec_false fact2169) (dec_true fact2170) (dec_false fact2173) (dec_false fact2174) (dec_false fact2158) (dec_true fact2156) (dec_false fact2176) (dec_false fact2175) (dec_true fact2177) (dec_false fact2178) (dec_true fact2171) (dec_false fact2179) (dec_false fact2165) (dec_false fact2180) (dec_false fact2184) (dec_false fact2185) (dec_false fact2187) (dec_false fact2157) (dec_false fact2183) (dec_false fact2172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10512 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HeDcpo), inferInstance, fact2188, realises1422⟩
-- 00001000100111000000000: open-extension(he-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1423 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)))) := ⟨fact2189, fact2191, fact2192, fact2193, fact2194, fact2195, fact2196, fact2197, fact2198, fact2199, fact2200, fact2201, fact2202, fact2203, fact2204, fact2205, fact2206, fact2207, fact2208, fact2209, fact2210, fact2211, fact2212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1423 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)) = (fun i ↦ (14608 : Nat).testBit i.val) :=
  Core.mk_realises 14608 (dec_false fact2189) (dec_false fact2191) (dec_false fact2192) (dec_false fact2193) (dec_true fact2194) (dec_false fact2195) (dec_false fact2196) (dec_false fact2197) (dec_true fact2198) (dec_false fact2199) (dec_false fact2200) (dec_true fact2201) (dec_true fact2202) (dec_true fact2203) (dec_false fact2204) (dec_false fact2205) (dec_false fact2206) (dec_false fact2207) (dec_false fact2208) (dec_false fact2209) (dec_false fact2210) (dec_false fact2211) (dec_false fact2212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HeDcpo)), inferInstance, fact2213, realises1423⟩
-- 00001000100101000000001: closed-extension(he-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1424 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) := ⟨fact2214, fact2215, fact2216, fact2217, fact2218, fact2219, fact2220, fact2221, fact2222, fact2223, fact2224, fact2225, fact2226, fact2227, fact2228, fact2229, fact2230, fact2231, fact2232, fact2233, fact2234, fact2235, fact2236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1424 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)) = (fun i ↦ (4204816 : Nat).testBit i.val) :=
  Core.mk_realises 4204816 (dec_false fact2214) (dec_false fact2215) (dec_false fact2216) (dec_false fact2217) (dec_true fact2218) (dec_false fact2219) (dec_false fact2220) (dec_false fact2221) (dec_true fact2222) (dec_false fact2223) (dec_false fact2224) (dec_true fact2225) (dec_false fact2226) (dec_true fact2227) (dec_false fact2228) (dec_false fact2229) (dec_false fact2230) (dec_false fact2231) (dec_false fact2232) (dec_false fact2233) (dec_false fact2234) (dec_false fact2235) (dec_true fact2236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1424 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)), inferInstance, fact2237, realises1424⟩
-- 00001000100111000000001: open-extension(closed-extension(he-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1425 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo)))) := ⟨fact2238, fact2239, fact2241, fact2246, fact2247, fact2248, fact2249, fact2250, fact2251, fact2252, fact2253, fact2254, fact2255, fact2256, fact2257, fact2240, fact2258, fact2263, fact2264, fact2265, fact2266, fact2262, fact2267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1425 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))) = (fun i ↦ (4208912 : Nat).testBit i.val) :=
  Core.mk_realises 4208912 (dec_false fact2238) (dec_false fact2239) (dec_false fact2241) (dec_false fact2246) (dec_true fact2247) (dec_false fact2248) (dec_false fact2249) (dec_false fact2250) (dec_true fact2251) (dec_false fact2252) (dec_false fact2253) (dec_true fact2254) (dec_true fact2255) (dec_true fact2256) (dec_false fact2257) (dec_false fact2240) (dec_false fact2258) (dec_false fact2263) (dec_false fact2264) (dec_false fact2265) (dec_false fact2266) (dec_false fact2262) (dec_true fact2267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedExtension (TopologyByExample.HeDcpo))), inferInstance, fact2268, realises1425⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
