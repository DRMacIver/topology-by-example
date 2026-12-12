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
public import TopologyByExample.Spaces.CofiniteNat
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
public import TopologyByExample.Spaces.PosetTwoZeros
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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactHausdorffProperties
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
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp15 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp21 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp28 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp32 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp36 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp37 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp38 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp47 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp48 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp50 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp57 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp58 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp59 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp60 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp61 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp63 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp66 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp67 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp69 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic28 _ _ _ Shared01.fact829 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp21)) :=
  propLogic28 _ _ _ Shared01.fact831 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic28 _ _ _ Shared01.fact827 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp21)) :=
  propLogic27 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp21) :=
  propLogic30 _ _ _ Shared03.fact1132 Shared01.fact824 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic30 _ _ _ Shared03.fact1127 Shared01.fact834 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1148 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1144 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1107 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1106 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1114 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1123 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic28 _ _ _ Shared01.fact821 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1141 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic27 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1134 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp21)) :=
  propLogic28 _ _ _ Shared01.fact823 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1118 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp21) :=
  propLogic30 _ _ _ Shared03.fact1152 Shared01.fact830 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp49) :=
  propLogic54 _ _ _ Shared03.fact1166 Shared03.fact1143 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp49) :=
  propLogic54 _ _ _ Shared03.fact1165 Shared03.fact1100 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact1342 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp49)) :=
  propLogic25 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp49) :=
  propLogic54 _ _ _ Shared03.fact1184 Shared03.fact1132 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic54 _ _ _ Shared03.fact1214 Shared03.fact1127 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1148 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1144 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1107 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1106 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1114 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1123 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact1171 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1141 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic25 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1134 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp49)) :=
  propLogic13 _ _ _ Shared03.fact1181 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact1118 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp49) :=
  propLogic54 _ _ _ Shared03.fact1211 Shared03.fact1152 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic16 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp21)))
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
private theorem condition52 : Nonempty (sp21) := by
  have h106 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := condition51
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h106
  have h100 : Nonempty (sp21) := inferInstance
  exact h100
private theorem fact53 : ¬(T1Space (sp9)) :=
  have _h107 : Nonempty (sp21) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp21)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h110 : Nonempty (sp21) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp21)))
private theorem fact55 : ¬(T2Space (sp9)) :=
  have _h113 : Nonempty (sp21) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp21)))
private theorem fact56 : TopologyByExample.DSpace (sp9) :=
  propLogic6 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp21)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic6 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp21)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic16 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp21)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic16 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp21)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic16 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp21)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic16 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp21)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic16 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp21)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic16 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp21)))
private theorem fact64 : CompactSpace (sp9) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp21)))
private theorem fact65 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic16 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp21)))
private theorem fact66 : ¬(PrespectralSpace (sp9)) :=
  propLogic16 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp21)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic16 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp21)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic16 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp21)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h142 : Nonempty (sp21) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact70 : ¬(Finite (sp9)) :=
  propLogic16 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp21)))
private theorem fact71 : ¬(Countable (sp9)) :=
  propLogic16 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp21)))
private theorem fact72 : ¬(FirstCountableTopology (sp9)) :=
  propLogic16 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp21)))
private theorem fact73 : ¬(SecondCountableTopology (sp9)) :=
  propLogic16 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp21)))
private theorem fact74 : ¬(BaireSpace (sp9)) :=
  propLogic16 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp21)))
private theorem fact75 : T0Space (sp9) :=
  propLogic6 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp21)))
private theorem fact76 : TopologyByExample.TDSpace (sp27) :=
  propLogic6 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (sp49) := by
  have h160 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h160
  have h159 : Nonempty (sp49) := inferInstance
  exact h159
private theorem fact78 : ¬(T1Space (sp27)) :=
  have _h161 : Nonempty (sp49) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h164 : Nonempty (sp49) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact80 : ¬(T2Space (sp27)) :=
  have _h167 : Nonempty (sp49) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact81 : TopologyByExample.DSpace (sp27) :=
  propLogic6 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact82 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic6 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic16 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic16 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic16 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic16 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic16 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact88 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic16 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact89 : CompactSpace (sp27) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact90 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic16 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact91 : ¬(PrespectralSpace (sp27)) :=
  propLogic16 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic16 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic16 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h196 : Nonempty (sp49) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact95 : ¬(Finite (sp27)) :=
  propLogic16 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact96 : ¬(Countable (sp27)) :=
  propLogic16 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact97 : ¬(FirstCountableTopology (sp27)) :=
  propLogic16 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact98 : ¬(SecondCountableTopology (sp27)) :=
  propLogic16 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact99 : ¬(BaireSpace (sp27)) :=
  propLogic16 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact100 : T0Space (sp27) :=
  propLogic6 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact101 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic13 _ _ _ Shared03.fact485 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(T1Space (sp46)) :=
  propLogic13 _ _ _ Shared03.fact1242 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic13 _ _ _ Shared01.fact826 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : ¬(T2Space (sp46)) :=
  propLogic25 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : TopologyByExample.DSpace (sp46) :=
  propLogic54 _ _ _ Shared03.fact1235 Shared03.fact1132 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic54 _ _ _ Shared03.fact462 Shared03.fact1127 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1148 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1144 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1107 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1106 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(CompactSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1114 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : ¬(PrespectralSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1123 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic54 _ _ _ Shared01.fact899 Shared01.fact466 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1141 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic25 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : ¬(Finite (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1134 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : ¬(Countable (sp46)) :=
  propLogic13 _ _ _ Shared03.fact630 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact121 : ¬(FirstCountableTopology (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact122 : ¬(SecondCountableTopology (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact123 : ¬(BaireSpace (sp46)) :=
  propLogic25 _ _ _ Shared03.fact1118 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact124 : T0Space (sp46) :=
  propLogic54 _ _ _ Shared03.fact487 Shared03.fact1152 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact125 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic16 _ _ fact101 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty (sp46) := by
  have h262 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h262
  have h261 : Nonempty (sp46) := inferInstance
  exact h261
private theorem fact127 : ¬(T1Space (sp23)) :=
  have _h263 : Nonempty (sp46) := condition126
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h266 : Nonempty (sp46) := condition126
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact129 : ¬(T2Space (sp23)) :=
  have _h269 : Nonempty (sp46) := condition126
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact130 : TopologyByExample.DSpace (sp23) :=
  propLogic6 _ _ fact105 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact131 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic6 _ _ fact106 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact132 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic16 _ _ fact107 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact133 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic16 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact134 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic16 _ _ fact109 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact135 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic16 _ _ fact110 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact136 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic16 _ _ fact111 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact137 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic16 _ _ fact112 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact138 : CompactSpace (sp23) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact139 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic16 _ _ fact114 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact140 : ¬(PrespectralSpace (sp23)) :=
  propLogic16 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact141 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic6 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact142 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic16 _ _ fact117 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h298 : Nonempty (sp46) := condition126
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact144 : ¬(Finite (sp23)) :=
  propLogic16 _ _ fact119 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact145 : ¬(Countable (sp23)) :=
  propLogic16 _ _ fact120 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact146 : ¬(FirstCountableTopology (sp23)) :=
  propLogic16 _ _ fact121 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact147 : ¬(SecondCountableTopology (sp23)) :=
  propLogic16 _ _ fact122 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact148 : ¬(BaireSpace (sp23)) :=
  propLogic16 _ _ fact123 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact149 : T0Space (sp23) :=
  propLogic6 _ _ fact124 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact150 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic28 _ _ _ Shared01.fact238 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact151 : ¬(T1Space (sp15)) :=
  propLogic28 _ _ _ Shared00.fact971 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact152 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic28 _ _ _ Shared00.fact960 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact153 : ¬(T2Space (sp15)) :=
  propLogic27 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact154 : TopologyByExample.DSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact1132 Shared01.fact1032 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact155 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact1127 Shared00.fact975 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1148 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact157 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact158 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1144 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1107 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1106 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact161 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact162 : ¬(CompactSpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1114 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact163 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact164 : ¬(PrespectralSpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1123 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact165 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic28 _ _ _ Shared01.fact195 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact166 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1141 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic27 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact168 : ¬(Finite (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1134 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact169 : Countable (sp15) :=
  propLogic30 _ _ _ Shared03.fact1110 Shared01.fact212 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact170 : ¬(FirstCountableTopology (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact171 : ¬(SecondCountableTopology (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact172 : ¬(BaireSpace (sp15)) :=
  propLogic27 _ _ _ Shared03.fact1118 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact173 : T0Space (sp15) :=
  propLogic30 _ _ _ Shared03.fact1152 Shared01.fact243 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact174 : ¬(T1Space (sp45)) :=
  propLogic13 _ _ _ Shared02.fact867 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact175 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic13 _ _ _ Shared02.fact848 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact176 : ¬(T2Space (sp45)) :=
  propLogic25 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic25 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact178 : TopologyByExample.TDSpace (sp39) :=
  propLogic54 _ _ _ Shared03.fact688 Shared03.fact1143 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact179 : T1Space (sp39) :=
  propLogic54 _ _ _ Shared03.fact675 Shared03.fact1100 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact180 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic13 _ _ _ Shared03.fact746 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact181 : ¬(T2Space (sp39)) :=
  propLogic25 _ _ _ Shared00.fact372 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact182 : TopologyByExample.DSpace (sp39) :=
  propLogic54 _ _ _ Shared03.fact676 Shared03.fact1132 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact183 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic54 _ _ _ Shared03.fact758 Shared03.fact1127 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact184 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1148 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact185 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact186 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1144 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact187 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1107 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact188 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1106 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact189 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact190 : ¬(CompactSpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1114 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact191 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact192 : ¬(PrespectralSpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1123 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact193 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic13 _ _ _ Shared03.fact662 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact194 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1141 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic25 _ _ _ Shared00.fact374 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact196 : ¬(Finite (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1134 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact197 : Countable (sp39) :=
  propLogic54 _ _ _ Shared03.fact673 Shared03.fact1110 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact198 : ¬(FirstCountableTopology (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact199 : ¬(SecondCountableTopology (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact200 : ¬(BaireSpace (sp39)) :=
  propLogic25 _ _ _ Shared03.fact1118 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact201 : T0Space (sp39) :=
  propLogic54 _ _ _ Shared03.fact690 Shared03.fact1152 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact202 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic16 _ _ fact150 («conditional_rule.open-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition203 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h421 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition204 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h423 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition205 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h422 : Nonempty TopologyByExample.PosetTwoZeros := condition203
  let : Nonempty TopologyByExample.PosetTwoZeros := h422
  have h424 : Nonempty TopologyByExample.NatTopScottSpace := condition204
  let : Nonempty TopologyByExample.NatTopScottSpace := h424
  have h420 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition206 : Nonempty (sp15) := by
  have h425 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition205
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h425
  have h419 : Nonempty (sp15) := inferInstance
  exact h419
private theorem fact207 : ¬(T1Space (sp6)) :=
  have _h426 : Nonempty (sp15) := condition206
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact208 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h429 : Nonempty (sp15) := condition206
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact209 : ¬(T2Space (sp6)) :=
  have _h432 : Nonempty (sp15) := condition206
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact210 : TopologyByExample.DSpace (sp6) :=
  propLogic6 _ _ fact154 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact211 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic6 _ _ fact155 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact212 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic16 _ _ fact156 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact213 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic16 _ _ fact157 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact214 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic16 _ _ fact158 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact215 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic16 _ _ fact159 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact216 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic16 _ _ fact160 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact217 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic16 _ _ fact161 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact218 : CompactSpace (sp6) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact219 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic16 _ _ fact163 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact220 : ¬(PrespectralSpace (sp6)) :=
  propLogic16 _ _ fact164 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact221 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic16 _ _ fact165 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact222 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic16 _ _ fact166 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact223 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h461 : Nonempty (sp15) := condition206
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact224 : ¬(Finite (sp6)) :=
  propLogic16 _ _ fact168 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact225 : Countable (sp6) :=
  propLogic6 _ _ fact169 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact226 : ¬(FirstCountableTopology (sp6)) :=
  propLogic16 _ _ fact170 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact227 : ¬(SecondCountableTopology (sp6)) :=
  propLogic16 _ _ fact171 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact228 : ¬(BaireSpace (sp6)) :=
  propLogic16 _ _ fact172 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact229 : T0Space (sp6) :=
  propLogic6 _ _ fact173 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact230 : TopologyByExample.TDSpace (sp37) :=
  propLogic18 _ _ _ Shared03.fact751 Shared01.fact511 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact231 : ¬(T1Space (sp37)) :=
  propLogic14 _ _ _ Shared01.fact490 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact232 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact492 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact233 : ¬(T2Space (sp37)) :=
  propLogic14 _ _ _ Shared01.fact513 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact234 : TopologyByExample.DSpace (sp37) :=
  propLogic18 _ _ _ Shared03.fact744 Shared01.fact481 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact235 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic18 _ _ _ Shared03.fact760 Shared01.fact514 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact236 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact510 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact237 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic14 _ _ _ Shared01.fact447 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact238 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact507 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact239 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact451 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact240 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact463 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact241 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact478 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact242 : ¬(CompactSpace (sp37)) :=
  propLogic20 _ _ _ Shared02.fact1131 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact243 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact493 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact244 : ¬(PrespectralSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact470 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact245 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic18 _ _ _ Shared01.fact849 Shared01.fact467 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact246 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact500 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact515 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact248 : ¬(Finite (sp37)) :=
  propLogic14 _ _ _ Shared01.fact483 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact249 : Countable (sp37) :=
  propLogic18 _ _ _ Shared03.fact732 Shared01.fact479 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact250 : ¬(FirstCountableTopology (sp37)) :=
  propLogic14 _ _ _ Shared01.fact487 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact251 : ¬(SecondCountableTopology (sp37)) :=
  propLogic14 _ _ _ Shared01.fact509 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact252 : ¬(BaireSpace (sp37)) :=
  propLogic14 _ _ _ Shared01.fact462 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact253 : T0Space (sp37) :=
  propLogic18 _ _ _ Shared03.fact753 Shared01.fact512 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic14 _ _ _ Shared03.fact954 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact255 : ¬(T1Space (sp32)) :=
  propLogic14 _ _ _ Shared02.fact900 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic14 _ _ _ Shared02.fact890 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact257 : ¬(T2Space (sp32)) :=
  propLogic14 _ _ _ Shared02.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic14 _ _ _ Shared03.fact941 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic14 _ _ _ Shared03.fact958 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic14 _ _ _ Shared03.fact951 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact261 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact262 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact261 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact263 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact264 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact265 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic42 _ _ _ fact262 fact264 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact266 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact265 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact267 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic20 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact268 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact269 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact268 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact270 : T25Space TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact271 : T2Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact270 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact272 : T1Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact271 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact273 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact274 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact273 fact266 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact275 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic20 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact276 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact271 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact277 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact278 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact277 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact279 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact280 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact279 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact281 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ _ fact276 fact280 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact282 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic20 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact284 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic24 _ _ _ fact271 fact278 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact285 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact286 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact287 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic20 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact288 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact271 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact289 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic26 _ _ _ fact288 fact285 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact290 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic20 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact291 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact263 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact292 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact291 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact293 : ¬(CompactSpace (sp32)) :=
  propLogic20 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact294 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic20 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact295 : ¬(PrespectralSpace (sp32)) :=
  propLogic20 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact296 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic14 _ _ _ Shared03.fact931 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact297 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact298 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic20 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic20 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact300 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact301 : ¬(Finite (sp32)) :=
  propLogic20 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact302 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact303 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic87 _ _ fact302 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact304 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact305 : ¬(Countable (sp32)) :=
  propLogic20 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact306 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact307 : FirstCountableTopology (sp32) :=
  propLogic18 _ _ _ fact306 Shared03.fact944 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact308 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact309 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic87 _ _ fact308 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact310 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact311 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact312 : ¬(SecondCountableTopology (sp32)) :=
  propLogic20 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact313 : ¬(BaireSpace (sp32)) :=
  propLogic14 _ _ _ Shared03.fact928 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact314 : T0Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact315 : T0Space (sp32) :=
  propLogic18 _ _ _ fact314 Shared03.fact956 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact316 : TopologyByExample.TDSpace (sp44) :=
  propLogic18 _ _ _ fact273 Shared02.fact942 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(T1Space (sp44)) :=
  propLogic14 _ _ _ Shared02.fact945 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic14 _ _ _ Shared02.fact934 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(T2Space (sp44)) :=
  propLogic14 _ _ _ Shared02.fact947 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic14 _ _ _ Shared02.fact927 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic14 _ _ _ Shared02.fact948 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic14 _ _ _ Shared02.fact941 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic20 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact324 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic20 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic20 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact326 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic20 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact327 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic20 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(CompactSpace (sp44)) :=
  propLogic20 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic20 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : ¬(PrespectralSpace (sp44)) :=
  propLogic20 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic14 _ _ _ Shared02.fact915 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic20 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic20 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(Finite (sp44)) :=
  propLogic20 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : ¬(Countable (sp44)) :=
  propLogic20 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : FirstCountableTopology (sp44) :=
  propLogic18 _ _ _ fact306 Shared02.fact932 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact337 : ¬(SecondCountableTopology (sp44)) :=
  propLogic20 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact338 : ¬(BaireSpace (sp44)) :=
  propLogic14 _ _ _ Shared02.fact909 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : T0Space (sp44) :=
  propLogic18 _ _ _ fact314 Shared02.fact944 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact340 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic14 _ _ _ Shared01.fact677 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact341 : ¬(T1Space (sp16)) :=
  propLogic14 _ _ _ Shared01.fact679 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact342 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic14 _ _ _ Shared01.fact672 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact343 : ¬(T2Space (sp16)) :=
  propLogic14 _ _ _ Shared01.fact681 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact344 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact272 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact345 : TopologyByExample.DSpace (sp61) :=
  propLogic10 _ _ _ fact344 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact346 : TopologyByExample.DSpace (sp16) :=
  propLogic18 _ _ _ fact345 Shared01.fact668 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact347 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic14 _ _ _ Shared01.fact682 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact348 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic14 _ _ _ Shared01.fact676 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact349 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic14 _ _ _ Shared01.fact657 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact350 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic14 _ _ _ Shared01.fact674 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact351 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic14 _ _ _ Shared01.fact658 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact352 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic14 _ _ _ Shared01.fact660 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition353 : Nonempty TopologyByExample.HalfDisc := by
  have h709 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition354 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h711 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h711
private theorem fact355 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h710 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h712 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic20 _ _ _ fact289 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact356 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic20 _ _ _ fact355 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact357 : ¬(CompactSpace (sp61)) :=
  have _h717 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h718 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic20 _ _ _ fact292 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact358 : ¬(CompactSpace (sp16)) :=
  propLogic20 _ _ _ fact357 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact359 : ¬(LocallyCompactSpace (sp61)) :=
  have _h723 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h724 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic100 _ _ _ fact285 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact360 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic20 _ _ _ fact359 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact361 : ¬(PrespectralSpace (sp61)) :=
  have _h729 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h730 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic20 _ _ _ fact281 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact362 : ¬(PrespectralSpace (sp16)) :=
  propLogic20 _ _ _ fact361 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact363 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h735 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h736 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic68 _ _ _ _ _ Shared03.fact403 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact364 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic20 _ _ _ fact363 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact365 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h741 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h742 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact429 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact366 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic20 _ _ _ fact365 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact367 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic14 _ _ _ Shared01.fact685 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact368 : ¬(Finite (sp16)) :=
  propLogic14 _ _ _ Shared01.fact669 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact369 : ¬(Countable (sp61)) :=
  have _h751 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h752 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact416 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact370 : ¬(Countable (sp16)) :=
  propLogic20 _ _ _ fact369 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : FirstCountableTopology (sp61) :=
  propLogic10 _ _ _ fact306 Shared03.fact424 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact372 : FirstCountableTopology (sp16) :=
  propLogic18 _ _ _ fact371 Shared01.fact670 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact373 : ¬(SecondCountableTopology (sp61)) :=
  have _h761 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic21 _ _ fact311 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact374 : ¬(SecondCountableTopology (sp16)) :=
  propLogic20 _ _ _ fact373 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact375 : ¬(BaireSpace (sp16)) :=
  propLogic14 _ _ _ Shared01.fact659 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : T0Space (sp61) :=
  propLogic10 _ _ _ fact314 Shared03.fact443 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact377 : T0Space (sp16) :=
  propLogic18 _ _ _ fact376 Shared01.fact678 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact378 : TopologyByExample.TDSpace (sp36) :=
  propLogic30 _ _ _ fact273 Shared03.fact546 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact379 : ¬(T1Space (sp36)) :=
  propLogic28 _ _ _ Shared03.fact549 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact538 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact381 : ¬(T2Space (sp36)) :=
  propLogic28 _ _ _ Shared03.fact551 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact382 : TopologyByExample.DSpace (sp36) :=
  propLogic30 _ _ _ fact344 Shared03.fact529 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact383 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact552 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact384 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact545 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact385 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic27 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact386 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic27 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact387 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic27 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact388 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic27 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact389 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic27 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact390 : ¬(CompactSpace (sp36)) :=
  propLogic27 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact391 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic27 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact392 : ¬(PrespectralSpace (sp36)) :=
  propLogic27 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact393 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact520 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic27 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic27 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact396 : ¬(Finite (sp36)) :=
  propLogic27 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact397 : ¬(Countable (sp36)) :=
  propLogic27 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact398 : FirstCountableTopology (sp36) :=
  propLogic30 _ _ _ fact306 Shared03.fact536 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact399 : ¬(SecondCountableTopology (sp36)) :=
  propLogic27 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact400 : ¬(BaireSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact518 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact401 : T0Space (sp36) :=
  propLogic30 _ _ _ fact314 Shared03.fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact402 : TopologyByExample.TDSpace (sp47) :=
  propLogic30 _ _ _ fact273 Shared02.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact403 : T1Space (sp47) :=
  propLogic30 _ _ _ fact272 Shared00.fact780 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact404 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic28 _ _ _ Shared00.fact768 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact405 : ¬(T2Space (sp47)) :=
  propLogic28 _ _ _ Shared00.fact781 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact406 : TopologyByExample.DSpace (sp47) :=
  propLogic30 _ _ _ fact344 Shared02.fact429 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact407 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic28 _ _ _ Shared02.fact458 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact408 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic28 _ _ _ Shared02.fact448 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact409 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic27 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact410 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic27 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact411 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic27 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact412 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic27 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact413 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic27 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact414 : ¬(CompactSpace (sp47)) :=
  propLogic27 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact415 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic27 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact416 : ¬(PrespectralSpace (sp47)) :=
  propLogic27 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact417 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic28 _ _ _ Shared02.fact423 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic27 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic27 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact420 : ¬(Finite (sp47)) :=
  propLogic27 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact421 : ¬(Countable (sp47)) :=
  propLogic27 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact422 : FirstCountableTopology (sp47) :=
  propLogic30 _ _ _ fact306 Shared02.fact436 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact423 : ¬(SecondCountableTopology (sp47)) :=
  propLogic27 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact424 : ¬(BaireSpace (sp47)) :=
  propLogic28 _ _ _ Shared02.fact418 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact425 : T0Space (sp47) :=
  propLogic30 _ _ _ fact314 Shared02.fact454 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact426 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic16 _ _ fact254 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition427 : Nonempty (sp32) := by
  have h870 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h870
  have h869 : Nonempty (sp32) := inferInstance
  exact h869
private theorem fact428 : ¬(T1Space (sp13)) :=
  have _h871 : Nonempty (sp32) := condition427
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact429 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h874 : Nonempty (sp32) := condition427
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact430 : ¬(T2Space (sp13)) :=
  have _h877 : Nonempty (sp32) := condition427
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact431 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic16 _ _ fact258 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact432 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic16 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact433 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic16 _ _ fact260 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact434 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic16 _ _ fact267 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact435 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic16 _ _ fact275 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact436 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic16 _ _ fact283 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact437 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic16 _ _ fact287 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact438 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic16 _ _ fact290 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact439 : CompactSpace (sp13) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact440 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic16 _ _ fact294 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact441 : ¬(PrespectralSpace (sp13)) :=
  propLogic16 _ _ fact295 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact442 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic16 _ _ fact296 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact443 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic16 _ _ fact298 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact444 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h906 : Nonempty (sp32) := condition427
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact445 : ¬(Finite (sp13)) :=
  propLogic16 _ _ fact301 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact446 : ¬(Countable (sp13)) :=
  propLogic16 _ _ fact305 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact447 : FirstCountableTopology (sp13) :=
  propLogic6 _ _ fact307 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact448 : ¬(SecondCountableTopology (sp13)) :=
  propLogic16 _ _ fact312 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact449 : ¬(BaireSpace (sp13)) :=
  propLogic16 _ _ fact313 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact450 : T0Space (sp13) :=
  propLogic6 _ _ fact315 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact451 : TopologyByExample.TDSpace (sp22) :=
  propLogic6 _ _ fact316 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition452 : Nonempty (sp44) := by
  have h924 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h924
  have h923 : Nonempty (sp44) := inferInstance
  exact h923
private theorem fact453 : ¬(T1Space (sp22)) :=
  have _h925 : Nonempty (sp44) := condition452
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact454 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h928 : Nonempty (sp44) := condition452
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact455 : ¬(T2Space (sp22)) :=
  have _h931 : Nonempty (sp44) := condition452
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact456 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic16 _ _ fact320 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact457 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic16 _ _ fact321 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact458 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic16 _ _ fact322 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact459 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic16 _ _ fact323 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact460 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic16 _ _ fact324 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact461 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic16 _ _ fact325 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact462 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic16 _ _ fact326 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact463 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic16 _ _ fact327 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact464 : CompactSpace (sp22) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact465 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic16 _ _ fact329 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact466 : ¬(PrespectralSpace (sp22)) :=
  propLogic16 _ _ fact330 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact467 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic16 _ _ fact331 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact468 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic16 _ _ fact332 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact469 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h960 : Nonempty (sp44) := condition452
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact470 : ¬(Finite (sp22)) :=
  propLogic16 _ _ fact334 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact471 : ¬(Countable (sp22)) :=
  propLogic16 _ _ fact335 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact472 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact336 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact473 : ¬(SecondCountableTopology (sp22)) :=
  propLogic16 _ _ fact337 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact474 : ¬(BaireSpace (sp22)) :=
  propLogic16 _ _ fact338 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact475 : T0Space (sp22) :=
  propLogic6 _ _ fact339 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact476 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic16 _ _ fact340 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition477 : Nonempty (sp61) := by
  have h979 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h979
  have h980 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h980
  have h978 : Nonempty (sp61) := inferInstance
  exact h978
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition478 : Nonempty (sp16) := by
  have h981 : Nonempty (sp61) := condition477
  let : Nonempty (sp61) := h981
  have h977 : Nonempty (sp16) := inferInstance
  exact h977
private theorem fact479 : ¬(T1Space (sp7)) :=
  have _h982 : Nonempty (sp16) := condition478
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact480 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h985 : Nonempty (sp16) := condition478
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact481 : ¬(T2Space (sp7)) :=
  have _h988 : Nonempty (sp16) := condition478
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact482 : TopologyByExample.DSpace (sp7) :=
  propLogic6 _ _ fact346 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact483 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic16 _ _ fact347 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact484 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic16 _ _ fact348 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact485 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic16 _ _ fact349 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact486 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic16 _ _ fact350 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact487 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic16 _ _ fact351 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact488 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic16 _ _ fact352 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact489 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic16 _ _ fact356 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact490 : CompactSpace (sp7) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact491 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic16 _ _ fact360 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact492 : ¬(PrespectralSpace (sp7)) :=
  propLogic16 _ _ fact362 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact493 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic16 _ _ fact364 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic16 _ _ fact366 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact495 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1017 : Nonempty (sp16) := condition478
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact496 : ¬(Finite (sp7)) :=
  propLogic16 _ _ fact368 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact497 : ¬(Countable (sp7)) :=
  propLogic16 _ _ fact370 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact498 : FirstCountableTopology (sp7) :=
  propLogic6 _ _ fact372 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact499 : ¬(SecondCountableTopology (sp7)) :=
  propLogic16 _ _ fact374 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact500 : ¬(BaireSpace (sp7)) :=
  propLogic16 _ _ fact375 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact501 : T0Space (sp7) :=
  propLogic6 _ _ fact377 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact502 : TopologyByExample.TDSpace (sp25) :=
  propLogic6 _ _ fact402 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition503 : Nonempty (sp47) := by
  have h1035 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h1035
  have h1034 : Nonempty (sp47) := inferInstance
  exact h1034
private theorem fact504 : ¬(T1Space (sp25)) :=
  have _h1036 : Nonempty (sp47) := condition503
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact505 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1039 : Nonempty (sp47) := condition503
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact506 : ¬(T2Space (sp25)) :=
  have _h1042 : Nonempty (sp47) := condition503
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact507 : TopologyByExample.DSpace (sp25) :=
  propLogic6 _ _ fact406 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact508 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic16 _ _ fact407 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact509 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic16 _ _ fact408 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact510 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic16 _ _ fact409 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact511 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic16 _ _ fact410 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact512 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic16 _ _ fact411 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact513 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic16 _ _ fact412 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact514 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic16 _ _ fact413 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact515 : CompactSpace (sp25) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact516 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic16 _ _ fact415 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact517 : ¬(PrespectralSpace (sp25)) :=
  propLogic16 _ _ fact416 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact518 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic16 _ _ fact417 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact519 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic16 _ _ fact418 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact520 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1071 : Nonempty (sp47) := condition503
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact521 : ¬(Finite (sp25)) :=
  propLogic16 _ _ fact420 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact522 : ¬(Countable (sp25)) :=
  propLogic16 _ _ fact421 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact523 : FirstCountableTopology (sp25) :=
  propLogic6 _ _ fact422 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact524 : ¬(SecondCountableTopology (sp25)) :=
  propLogic16 _ _ fact423 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact525 : ¬(BaireSpace (sp25)) :=
  propLogic16 _ _ fact424 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact526 : T0Space (sp25) :=
  propLogic6 _ _ fact425 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact527 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic14 _ _ _ Shared01.fact677 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : ¬(T1Space (sp14)) :=
  propLogic14 _ _ _ Shared01.fact679 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic14 _ _ _ Shared01.fact672 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(T2Space (sp14)) :=
  propLogic14 _ _ _ Shared01.fact681 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : T2Space TopologyByExample.Helly.Space := inferInstance
private theorem fact532 : T1Space TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact531 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
private theorem fact533 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact532 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact534 : TopologyByExample.DSpace (sp59) :=
  propLogic10 _ _ _ fact533 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact535 : TopologyByExample.DSpace (sp14) :=
  propLogic18 _ _ _ fact534 Shared01.fact668 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic14 _ _ _ Shared01.fact682 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic14 _ _ _ Shared01.fact676 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic14 _ _ _ Shared01.fact657 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic14 _ _ _ Shared01.fact674 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic14 _ _ _ Shared01.fact658 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic14 _ _ _ Shared01.fact660 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : CompactSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact543 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact544 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact531 fact543 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
private theorem fact545 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact544 fact543 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact546 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact545 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact547 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic10 _ _ _ fact546 Shared03.fact414 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact548 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic18 _ _ _ fact547 Shared01.fact666 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : CompactSpace (sp59) :=
  propLogic10 _ _ _ fact542 Shared03.fact406 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact550 : CompactSpace (sp14) :=
  propLogic18 _ _ _ fact549 Shared01.fact664 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : LocallyCompactSpace (sp59) :=
  propLogic10 _ _ _ fact545 Shared03.fact398 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact552 : LocallyCompactSpace (sp14) :=
  propLogic18 _ _ _ fact551 Shared01.fact673 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact531 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
private theorem fact554 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
private theorem fact555 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact554 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact556 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact555 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact557 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
private theorem fact558 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact557 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact559 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic32 _ _ _ fact556 fact558 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact560 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ _ fact553 fact559 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition561 : Nonempty TopologyByExample.Helly.Space := by
  have h1147 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1147
private theorem fact562 : ¬(PrespectralSpace (sp59)) :=
  have _h1148 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h1149 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic20 _ _ _ fact560 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact563 : ¬(PrespectralSpace (sp14)) :=
  propLogic20 _ _ _ fact562 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h1154 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h1155 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic68 _ _ _ _ _ Shared03.fact403 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact565 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic20 _ _ _ fact564 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h1160 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h1161 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact429 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic20 _ _ _ fact566 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic14 _ _ _ Shared01.fact685 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : ¬(Finite (sp14)) :=
  propLogic14 _ _ _ Shared01.fact669 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(Countable (sp59)) :=
  have _h1170 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h1171 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact416 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact571 : ¬(Countable (sp14)) :=
  propLogic20 _ _ _ fact570 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
private theorem fact573 : FirstCountableTopology (sp59) :=
  propLogic10 _ _ _ fact572 Shared03.fact424 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact574 : FirstCountableTopology (sp14) :=
  propLogic18 _ _ _ fact573 Shared01.fact670 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
private theorem fact576 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact577 : ¬(SecondCountableTopology (sp59)) :=
  have _h1182 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic21 _ _ fact576 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact578 : ¬(SecondCountableTopology (sp14)) :=
  propLogic20 _ _ _ fact577 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(BaireSpace (sp14)) :=
  propLogic14 _ _ _ Shared01.fact659 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : T0Space TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact532 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
private theorem fact581 : T0Space (sp59) :=
  propLogic10 _ _ _ fact580 Shared03.fact443 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact582 : T0Space (sp14) :=
  propLogic18 _ _ _ fact581 Shared01.fact678 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact532 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
private theorem fact584 : TopologyByExample.TDSpace (sp35) :=
  propLogic30 _ _ _ fact583 Shared03.fact546 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact585 : ¬(T1Space (sp35)) :=
  propLogic28 _ _ _ Shared03.fact549 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact586 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact538 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact587 : ¬(T2Space (sp35)) :=
  propLogic28 _ _ _ Shared03.fact551 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact588 : TopologyByExample.DSpace (sp35) :=
  propLogic30 _ _ _ fact533 Shared03.fact529 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact589 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact552 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact590 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact545 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact591 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact592 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact591 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
private theorem fact593 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact575 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact594 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic24 _ _ _ fact592 fact593 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
private theorem fact595 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic12 _ _ _ fact532 fact594 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact596 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic27 _ _ _ fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact597 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic7 _ _ _ fact583 fact595 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact598 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic27 _ _ _ fact597 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact599 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic7 _ _ _ fact583 fact595 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact600 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact599 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact601 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic27 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic27 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact603 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic30 _ _ _ fact546 Shared03.fact527 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact604 : CompactSpace (sp35) :=
  propLogic30 _ _ _ fact542 Shared03.fact522 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact605 : LocallyCompactSpace (sp35) :=
  propLogic30 _ _ _ fact545 Shared03.fact539 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact606 : ¬(PrespectralSpace (sp35)) :=
  propLogic27 _ _ _ fact560 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact607 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact520 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact608 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact531 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic116 _ _ _ _ fact608 fact572 fact593 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact610 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic27 _ _ _ fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact611 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic27 _ _ _ fact559 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact612 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact613 : ¬(Finite (sp35)) :=
  propLogic27 _ _ _ fact612 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact614 : ¬(Countable (sp35)) :=
  propLogic27 _ _ _ fact593 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact615 : FirstCountableTopology (sp35) :=
  propLogic30 _ _ _ fact572 Shared03.fact536 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact616 : ¬(SecondCountableTopology (sp35)) :=
  propLogic27 _ _ _ fact576 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact617 : ¬(BaireSpace (sp35)) :=
  propLogic28 _ _ _ Shared03.fact518 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact618 : T0Space (sp35) :=
  propLogic30 _ _ _ fact580 Shared03.fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact619 : TopologyByExample.TDSpace (sp42) :=
  propLogic30 _ _ _ fact583 Shared02.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact620 : T1Space (sp42) :=
  propLogic30 _ _ _ fact532 Shared00.fact780 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact621 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic28 _ _ _ Shared00.fact768 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact622 : ¬(T2Space (sp42)) :=
  propLogic28 _ _ _ Shared00.fact781 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact623 : TopologyByExample.DSpace (sp42) :=
  propLogic30 _ _ _ fact533 Shared02.fact429 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact624 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact458 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact625 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact448 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact626 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic27 _ _ _ fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact627 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic27 _ _ _ fact597 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact628 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic27 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact629 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic27 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact630 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic30 _ _ _ fact546 Shared00.fact760 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact631 : CompactSpace (sp42) :=
  propLogic30 _ _ _ fact542 Shared00.fact754 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact632 : LocallyCompactSpace (sp42) :=
  propLogic30 _ _ _ fact545 Shared00.fact769 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact633 : ¬(PrespectralSpace (sp42)) :=
  propLogic27 _ _ _ fact560 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact634 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact423 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact635 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic27 _ _ _ fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact636 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic27 _ _ _ fact559 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact637 : ¬(Finite (sp42)) :=
  propLogic27 _ _ _ fact612 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact638 : ¬(Countable (sp42)) :=
  propLogic27 _ _ _ fact593 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact639 : FirstCountableTopology (sp42) :=
  propLogic30 _ _ _ fact572 Shared02.fact436 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact640 : ¬(SecondCountableTopology (sp42)) :=
  propLogic27 _ _ _ fact576 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact641 : ¬(BaireSpace (sp42)) :=
  propLogic28 _ _ _ Shared02.fact418 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact642 : T0Space (sp42) :=
  propLogic30 _ _ _ fact580 Shared02.fact454 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact643 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact953 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact644 : ¬(T1Space (sp65)) :=
  propLogic25 _ _ _ Shared02.fact899 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact645 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic25 _ _ _ Shared00.fact1021 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact646 : ¬(T2Space (sp65)) :=
  propLogic25 _ _ _ Shared00.fact1025 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact647 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact800 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact648 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact823 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact649 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact650 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic13 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact651 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic13 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact652 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic13 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact653 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic13 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact654 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic13 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact655 : ¬(CompactSpace (sp65)) :=
  propLogic13 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact656 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic13 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact657 : ¬(PrespectralSpace (sp65)) :=
  propLogic13 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact658 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact276 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact659 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic54 _ _ _ fact658 Shared03.fact795 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic13 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic13 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact662 : ¬(Finite (sp65)) :=
  propLogic13 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact663 : ¬(Countable (sp65)) :=
  propLogic13 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact664 : FirstCountableTopology (sp65) :=
  propLogic54 _ _ _ fact306 Shared03.fact808 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact665 : ¬(SecondCountableTopology (sp65)) :=
  propLogic13 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact666 : ¬(BaireSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact926 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact667 : T0Space (sp65) :=
  propLogic54 _ _ _ fact314 Shared03.fact822 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact668 : TopologyByExample.TDSpace (sp66) :=
  propLogic54 _ _ _ fact273 Shared03.fact196 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : ¬(T1Space (sp66)) :=
  propLogic25 _ _ _ Shared03.fact197 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact670 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact190 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact671 : ¬(T2Space (sp66)) :=
  propLogic25 _ _ _ Shared03.fact198 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact187 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact194 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact195 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic13 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic13 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic13 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact678 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic13 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic13 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : ¬(CompactSpace (sp66)) :=
  propLogic13 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic13 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact682 : ¬(PrespectralSpace (sp66)) :=
  propLogic13 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic54 _ _ _ fact658 Shared03.fact181 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact684 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic13 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic13 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact686 : ¬(Finite (sp66)) :=
  propLogic13 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact687 : ¬(Countable (sp66)) :=
  propLogic13 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact688 : FirstCountableTopology (sp66) :=
  propLogic54 _ _ _ fact306 Shared03.fact189 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact689 : ¬(SecondCountableTopology (sp66)) :=
  propLogic13 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : ¬(BaireSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact178 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact691 : T0Space (sp66) :=
  propLogic54 _ _ _ fact314 Shared03.fact193 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact692 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic28 _ _ _ Shared01.fact677 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : ¬(T1Space (sp50)) :=
  propLogic28 _ _ _ Shared01.fact679 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact694 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic28 _ _ _ Shared01.fact672 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact695 : ¬(T2Space (sp50)) :=
  propLogic28 _ _ _ Shared01.fact681 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : TopologyByExample.DSpace (sp50) :=
  propLogic30 _ _ _ fact344 Shared01.fact668 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact697 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic28 _ _ _ Shared01.fact682 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact698 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic28 _ _ _ Shared01.fact676 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact699 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic27 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact700 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic27 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact701 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic27 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic27 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic27 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : ¬(CompactSpace (sp50)) :=
  propLogic27 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact705 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic27 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : ¬(PrespectralSpace (sp50)) :=
  propLogic27 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic30 _ _ _ fact658 Shared01.fact662 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic27 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic27 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(Finite (sp50)) :=
  propLogic27 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : ¬(Countable (sp50)) :=
  propLogic27 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : FirstCountableTopology (sp50) :=
  propLogic30 _ _ _ fact306 Shared01.fact670 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : ¬(SecondCountableTopology (sp50)) :=
  propLogic27 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : ¬(BaireSpace (sp50)) :=
  propLogic28 _ _ _ Shared01.fact659 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : T0Space (sp50) :=
  propLogic30 _ _ _ fact314 Shared01.fact678 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : TopologyByExample.TDSpace (sp54) :=
  propLogic54 _ _ _ fact273 Shared01.fact407 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact717 : ¬(T1Space (sp54)) :=
  propLogic25 _ _ _ Shared01.fact410 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic25 _ _ _ Shared01.fact400 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact719 : ¬(T2Space (sp54)) :=
  propLogic25 _ _ _ Shared01.fact411 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact720 : TopologyByExample.DSpace (sp54) :=
  propLogic54 _ _ _ fact344 Shared01.fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact721 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic25 _ _ _ Shared01.fact412 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact722 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic25 _ _ _ Shared01.fact406 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact723 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic13 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact724 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic13 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact725 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic13 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact726 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic13 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact727 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic13 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact728 : ¬(CompactSpace (sp54)) :=
  propLogic13 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact729 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic13 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact730 : ¬(PrespectralSpace (sp54)) :=
  propLogic13 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact731 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic54 _ _ _ fact658 Shared01.fact385 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact732 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic13 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact733 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic13 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact734 : ¬(Finite (sp54)) :=
  propLogic13 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact735 : ¬(Countable (sp54)) :=
  propLogic13 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact736 : FirstCountableTopology (sp54) :=
  propLogic54 _ _ _ fact306 Shared01.fact399 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact737 : ¬(SecondCountableTopology (sp54)) :=
  propLogic13 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact738 : ¬(BaireSpace (sp54)) :=
  propLogic25 _ _ _ Shared01.fact381 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact739 : T0Space (sp54) :=
  propLogic54 _ _ _ fact314 Shared01.fact409 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact740 : TopologyByExample.TDSpace (sp70) :=
  propLogic18 _ _ _ fact273 Shared03.fact541 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : T1Space (sp70) :=
  propLogic18 _ _ _ fact272 Shared03.fact507 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : ¬(T2Space (sp70)) :=
  propLogic14 _ _ _ Shared03.fact550 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : TopologyByExample.DSpace (sp70) :=
  propLogic18 _ _ _ fact344 Shared03.fact508 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact509 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact510 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic14 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact542 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact512 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact511 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic20 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : ¬(CompactSpace (sp70)) :=
  propLogic20 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic20 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : ¬(PrespectralSpace (sp70)) :=
  propLogic20 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic18 _ _ _ fact658 Shared02.fact187 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic20 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact554 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : ¬(Finite (sp70)) :=
  propLogic14 _ _ _ Shared03.fact532 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(Countable (sp70)) :=
  propLogic20 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : FirstCountableTopology (sp70) :=
  propLogic18 _ _ _ fact306 Shared03.fact535 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : ¬(SecondCountableTopology (sp70)) :=
  propLogic20 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(BaireSpace (sp70)) :=
  propLogic14 _ _ _ Shared03.fact517 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : T0Space (sp70) :=
  propLogic18 _ _ _ fact314 Shared03.fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic16 _ _ fact643 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition765 : Nonempty (sp65) := by
  have h1557 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h1557
  have h1556 : Nonempty (sp65) := inferInstance
  exact h1556
private theorem fact766 : ¬(T1Space (sp43)) :=
  have _h1558 : Nonempty (sp65) := condition765
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1561 : Nonempty (sp65) := condition765
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact768 : ¬(T2Space (sp43)) :=
  have _h1564 : Nonempty (sp65) := condition765
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact769 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic16 _ _ fact647 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact770 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic16 _ _ fact648 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact771 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic16 _ _ fact649 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact772 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic16 _ _ fact650 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact773 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic16 _ _ fact651 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact774 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic16 _ _ fact652 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact775 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic16 _ _ fact653 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact776 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic16 _ _ fact654 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact777 : CompactSpace (sp43) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact778 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic16 _ _ fact656 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact779 : ¬(PrespectralSpace (sp43)) :=
  propLogic16 _ _ fact657 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact780 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic6 _ _ fact659 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact781 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic16 _ _ fact660 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact782 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1593 : Nonempty (sp65) := condition765
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact783 : ¬(Finite (sp43)) :=
  propLogic16 _ _ fact662 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact784 : ¬(Countable (sp43)) :=
  propLogic16 _ _ fact663 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact785 : FirstCountableTopology (sp43) :=
  propLogic6 _ _ fact664 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact786 : ¬(SecondCountableTopology (sp43)) :=
  propLogic16 _ _ fact665 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact787 : ¬(BaireSpace (sp43)) :=
  propLogic16 _ _ fact666 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact788 : T0Space (sp43) :=
  propLogic6 _ _ fact667 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact789 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic16 _ _ fact692 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition790 : Nonempty (sp50) := by
  have h1611 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h1611
  have h1610 : Nonempty (sp50) := inferInstance
  exact h1610
private theorem fact791 : ¬(T1Space (sp29)) :=
  have _h1612 : Nonempty (sp50) := condition790
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact792 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1615 : Nonempty (sp50) := condition790
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact793 : ¬(T2Space (sp29)) :=
  have _h1618 : Nonempty (sp50) := condition790
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact794 : TopologyByExample.DSpace (sp29) :=
  propLogic6 _ _ fact696 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact795 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic16 _ _ fact697 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact796 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic16 _ _ fact698 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact797 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic16 _ _ fact699 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact798 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic16 _ _ fact700 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact799 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic16 _ _ fact701 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact800 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic16 _ _ fact702 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact801 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic16 _ _ fact703 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact802 : CompactSpace (sp29) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact803 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic16 _ _ fact705 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact804 : ¬(PrespectralSpace (sp29)) :=
  propLogic16 _ _ fact706 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact805 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic6 _ _ fact707 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact806 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic16 _ _ fact708 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact807 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1647 : Nonempty (sp50) := condition790
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact808 : ¬(Finite (sp29)) :=
  propLogic16 _ _ fact710 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact809 : ¬(Countable (sp29)) :=
  propLogic16 _ _ fact711 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact810 : FirstCountableTopology (sp29) :=
  propLogic6 _ _ fact712 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact811 : ¬(SecondCountableTopology (sp29)) :=
  propLogic16 _ _ fact713 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact812 : ¬(BaireSpace (sp29)) :=
  propLogic16 _ _ fact714 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact813 : T0Space (sp29) :=
  propLogic6 _ _ fact715 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact814 : TopologyByExample.TDSpace (sp55) :=
  propLogic6 _ _ fact740 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition815 : Nonempty (sp70) := by
  have h1665 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h1665
  have h1664 : Nonempty (sp70) := inferInstance
  exact h1664
private theorem fact816 : ¬(T1Space (sp55)) :=
  have _h1666 : Nonempty (sp70) := condition815
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact817 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1669 : Nonempty (sp70) := condition815
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact818 : ¬(T2Space (sp55)) :=
  have _h1672 : Nonempty (sp70) := condition815
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact819 : TopologyByExample.DSpace (sp55) :=
  propLogic6 _ _ fact744 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact820 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic16 _ _ fact745 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact821 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic16 _ _ fact746 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact822 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic16 _ _ fact747 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact823 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic16 _ _ fact748 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact824 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic16 _ _ fact749 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact825 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic16 _ _ fact750 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact826 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic16 _ _ fact751 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact827 : CompactSpace (sp55) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact828 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic16 _ _ fact753 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact829 : ¬(PrespectralSpace (sp55)) :=
  propLogic16 _ _ fact754 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact830 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic6 _ _ fact755 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact831 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic16 _ _ fact756 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact832 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1701 : Nonempty (sp70) := condition815
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact833 : ¬(Finite (sp55)) :=
  propLogic16 _ _ fact758 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact834 : ¬(Countable (sp55)) :=
  propLogic16 _ _ fact759 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact835 : FirstCountableTopology (sp55) :=
  propLogic6 _ _ fact760 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact836 : ¬(SecondCountableTopology (sp55)) :=
  propLogic16 _ _ fact761 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact837 : ¬(BaireSpace (sp55)) :=
  propLogic16 _ _ fact762 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact838 : T0Space (sp55) :=
  propLogic6 _ _ fact763 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact839 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic28 _ _ _ Shared01.fact677 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact840 : ¬(T1Space (sp48)) :=
  propLogic28 _ _ _ Shared01.fact679 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact841 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic28 _ _ _ Shared01.fact672 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact842 : ¬(T2Space (sp48)) :=
  propLogic28 _ _ _ Shared01.fact681 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact843 : TopologyByExample.DSpace (sp48) :=
  propLogic30 _ _ _ fact533 Shared01.fact668 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact844 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic28 _ _ _ Shared01.fact682 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact845 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic28 _ _ _ Shared01.fact676 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact846 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic27 _ _ _ fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact847 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic27 _ _ _ fact597 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact848 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic27 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact849 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic27 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact850 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic30 _ _ _ fact546 Shared01.fact666 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact851 : CompactSpace (sp48) :=
  propLogic30 _ _ _ fact542 Shared01.fact664 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact852 : LocallyCompactSpace (sp48) :=
  propLogic30 _ _ _ fact545 Shared01.fact673 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact853 : ¬(PrespectralSpace (sp48)) :=
  propLogic27 _ _ _ fact560 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact854 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact553 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact855 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic30 _ _ _ fact854 Shared01.fact662 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact856 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic27 _ _ _ fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact857 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic27 _ _ _ fact559 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact858 : ¬(Finite (sp48)) :=
  propLogic27 _ _ _ fact612 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact859 : ¬(Countable (sp48)) :=
  propLogic27 _ _ _ fact593 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact860 : FirstCountableTopology (sp48) :=
  propLogic30 _ _ _ fact572 Shared01.fact670 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact861 : ¬(SecondCountableTopology (sp48)) :=
  propLogic27 _ _ _ fact576 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact862 : ¬(BaireSpace (sp48)) :=
  propLogic28 _ _ _ Shared01.fact659 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact863 : T0Space (sp48) :=
  propLogic30 _ _ _ fact580 Shared01.fact678 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact864 : TopologyByExample.TDSpace (sp69) :=
  propLogic18 _ _ _ fact583 Shared03.fact541 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact865 : T1Space (sp69) :=
  propLogic18 _ _ _ fact532 Shared03.fact507 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact866 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact867 : ¬(T2Space (sp69)) :=
  propLogic14 _ _ _ Shared03.fact550 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact868 : TopologyByExample.DSpace (sp69) :=
  propLogic18 _ _ _ fact533 Shared03.fact508 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact869 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact509 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact870 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact510 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact871 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic14 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact872 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact542 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact873 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact512 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact874 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact511 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact875 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic18 _ _ _ fact546 Shared03.fact526 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact876 : CompactSpace (sp69) :=
  propLogic18 _ _ _ fact542 Shared03.fact521 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact877 : LocallyCompactSpace (sp69) :=
  propLogic18 _ _ _ fact545 Shared03.fact525 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact878 : ¬(PrespectralSpace (sp69)) :=
  propLogic20 _ _ _ fact560 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact879 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic18 _ _ _ fact854 Shared02.fact187 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact880 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic20 _ _ _ fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact881 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact554 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact882 : ¬(Finite (sp69)) :=
  propLogic14 _ _ _ Shared03.fact532 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact883 : ¬(Countable (sp69)) :=
  propLogic20 _ _ _ fact593 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact884 : FirstCountableTopology (sp69) :=
  propLogic18 _ _ _ fact572 Shared03.fact535 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact885 : ¬(SecondCountableTopology (sp69)) :=
  propLogic20 _ _ _ fact576 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact886 : ¬(BaireSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact517 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact887 : T0Space (sp69) :=
  propLogic18 _ _ _ fact580 Shared03.fact547 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact888 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact889 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact888 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact890 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact889 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact891 : TopologyByExample.TDSpace (sp52) :=
  propLogic9 _ _ _ fact890 Shared03.fact218 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition892 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1820 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1820
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition893 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1822
private theorem fact894 : ¬(T1Space (sp52)) :=
  have _h1821 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1823 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic25 _ _ _ Shared03.fact219 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact895 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1826 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1827 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic63 _ _ _ Shared03.fact213 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact896 : ¬(T2Space (sp52)) :=
  have _h1830 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1831 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic25 _ _ _ Shared03.fact220 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact897 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact889 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact898 : TopologyByExample.DSpace (sp52) :=
  propLogic9 _ _ _ fact897 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact899 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact888 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact900 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact899 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact901 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic9 _ _ _ fact900 Shared03.fact222 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact902 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact888 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact903 : TopologyByExample.SoberSpace (sp52) :=
  propLogic9 _ _ _ fact902 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact904 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact905 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact904 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact906 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h1850 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1851 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact905 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact907 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact890 fact905 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact908 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h1856 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1857 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic31 _ _ _ _ _ fact907 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact909 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact890 fact905 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact910 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact909 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h1864 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1865 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact910 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h1868 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1869 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact909 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact914 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact913 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact915 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic9 _ _ _ fact914 Shared03.fact208 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact917 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact916 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact918 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact917 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact919 : ¬(CompactSpace (sp52)) :=
  have _h1880 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1881 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact918 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : LocallyCompactSpace (sp52) :=
  propLogic9 _ _ _ fact913 Shared03.fact207 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact922 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact923 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact922 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact924 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic32 _ _ _ fact921 fact923 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact925 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ _ fact899 fact924 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact926 : ¬(PrespectralSpace (sp52)) :=
  have _h1892 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1893 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact925 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1896 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1897 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic29 _ _ _ _ _ Shared03.fact204 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact918 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact929 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1902 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1903 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact928 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1906 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1907 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact924 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact932 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact931 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact933 : ¬(Finite (sp52)) :=
  have _h1914 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1915 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact932 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact935 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic39 _ _ _ fact889 fact934 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact936 : ¬(Countable (sp52)) :=
  have _h1920 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1921 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact935 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : ¬(FirstCountableTopology (sp52)) :=
  have _h1924 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic21 _ _ fact904 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : ¬(SecondCountableTopology (sp52)) :=
  have _h1927 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic21 _ _ fact931 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact913 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact940 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ _ fact888 fact939 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact941 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ _ fact940 fact939 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact942 : BaireSpace (sp52) :=
  have _h1936 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  have _h1937 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic58 _ _ _ _ _ _ _ fact941 Shared03.fact207 Shared03.fact222 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact943 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact889 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact944 : T0Space (sp52) :=
  propLogic9 _ _ _ fact943 Shared03.fact217 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : TopologyByExample.TDSpace (sp60) :=
  propLogic47 _ _ fact890 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact946 : ¬(T1Space (sp60)) :=
  have _h1946 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact947 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1949 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact948 : ¬(T2Space (sp60)) :=
  have _h1952 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact949 : TopologyByExample.DSpace (sp60) :=
  propLogic47 _ _ fact897 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact950 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic47 _ _ fact900 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact951 : TopologyByExample.SoberSpace (sp60) :=
  propLogic47 _ _ fact902 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact952 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic21 _ _ fact905 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact953 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic98 _ _ _ fact907 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic51 _ _ fact910 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic51 _ _ fact909 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact956 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic47 _ _ fact914 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact957 : ¬(CompactSpace (sp60)) :=
  propLogic51 _ _ fact918 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact958 : LocallyCompactSpace (sp60) :=
  propLogic47 _ _ fact913 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact959 : ¬(PrespectralSpace (sp60)) :=
  propLogic51 _ _ fact925 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact960 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact899 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact961 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic47 _ _ fact960 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact962 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic51 _ _ fact928 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact963 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1983 : Nonempty TopologyByExample.GillmanJerisonLambda := condition892
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact964 : ¬(Finite (sp60)) :=
  propLogic51 _ _ fact932 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact965 : ¬(Countable (sp60)) :=
  propLogic51 _ _ fact935 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact966 : ¬(FirstCountableTopology (sp60)) :=
  propLogic51 _ _ fact904 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact967 : ¬(SecondCountableTopology (sp60)) :=
  propLogic51 _ _ fact931 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact968 : BaireSpace (sp60) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact969 : T0Space (sp60) :=
  propLogic47 _ _ fact943 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact970 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic16 _ _ fact150 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact971 : ¬(T1Space (sp4)) :=
  have _h2000 : Nonempty (sp15) := condition206
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact972 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2003 : Nonempty (sp15) := condition206
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact973 : ¬(T2Space (sp4)) :=
  have _h2006 : Nonempty (sp15) := condition206
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact974 : TopologyByExample.DSpace (sp4) :=
  propLogic6 _ _ fact154 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact975 : TopologyByExample.WellFilteredSpace (sp4) :=
  propLogic6 _ _ fact155 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact976 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic16 _ _ fact156 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact977 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic15 _ _ fact157 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact978 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic23 _ _ _ fact158 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact979 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic16 _ _ fact159 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact980 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic16 _ _ fact160 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact981 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic16 _ _ fact161 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact982 : ¬(CompactSpace (sp4)) :=
  propLogic16 _ _ fact162 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact983 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic16 _ _ fact163 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact984 : ¬(PrespectralSpace (sp4)) :=
  propLogic16 _ _ fact164 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact985 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic16 _ _ fact165 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact986 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic16 _ _ fact166 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact987 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2035 : Nonempty (sp15) := condition206
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact988 : ¬(Finite (sp4)) :=
  propLogic16 _ _ fact168 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact989 : Countable (sp4) :=
  propLogic6 _ _ fact169 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact990 : ¬(FirstCountableTopology (sp4)) :=
  propLogic16 _ _ fact170 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact991 : ¬(SecondCountableTopology (sp4)) :=
  propLogic16 _ _ fact171 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact992 : BaireSpace (sp4) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact993 : T0Space (sp4) :=
  propLogic6 _ _ fact173 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact994 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic51 _ _ fact202 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact995 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact994 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact996 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic51 _ _ fact221 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact997 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact996 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact998 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact999 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2062 : Nonempty (sp15) := condition206
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp15)))
private theorem fact1000 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic21 _ _ fact999 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1001 : ¬(T2Space (sp0)) :=
  propLogic35 _ _ _ fact998 fact1000 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1002 : TopologyByExample.DSpace (sp0) :=
  propLogic47 _ _ fact210 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1003 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic47 _ _ fact211 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1004 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic51 _ _ fact212 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1005 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic21 _ _ fact213 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1006 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact214 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1007 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic51 _ _ fact215 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1008 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic51 _ _ fact216 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1009 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic51 _ _ fact217 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1010 : CompactSpace (sp0) :=
  propLogic47 _ _ fact218 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1011 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic51 _ _ fact219 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1012 : ¬(PrespectralSpace (sp0)) :=
  propLogic51 _ _ fact220 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1013 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic51 _ _ fact222 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1014 : LocallyPathConnectedSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1015 : LocallyConnectedSpace (sp0) :=
  propLogic5 _ _ fact1014 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1016 : CountablyCompactSpace (sp6) :=
  propLogic17 _ («conditional_rule.open-extension-countably-compact» (X := (sp15)))
private theorem fact1017 : CountablyCompactSpace (sp0) :=
  propLogic47 _ _ fact1016 («conditional_rule.closed-extension-countably-compact» (X := (sp6)))
private theorem fact1018 : ¬(FirstCountableTopology (sp0)) :=
  propLogic51 _ _ fact226 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1019 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic32 _ _ _ fact1017 fact1018 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1020 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic32 _ _ _ fact1015 fact1019 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1021 : ¬(Finite (sp0)) :=
  propLogic51 _ _ fact224 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1022 : Countable (sp0) :=
  propLogic47 _ _ fact225 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1023 : ¬(SecondCountableTopology (sp0)) :=
  propLogic51 _ _ fact227 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1024 : BaireSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1025 : T0Space (sp0) :=
  propLogic47 _ _ fact229 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1026 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic16 _ _ fact254 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1027 : ¬(T1Space (sp12)) :=
  have _h2117 : Nonempty (sp32) := condition427
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1028 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2120 : Nonempty (sp32) := condition427
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1029 : ¬(T2Space (sp12)) :=
  have _h2123 : Nonempty (sp32) := condition427
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1030 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic16 _ _ fact258 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1031 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic16 _ _ fact259 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1032 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic16 _ _ fact260 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1033 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic15 _ _ fact267 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1034 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic23 _ _ _ fact275 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1035 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic16 _ _ fact283 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1036 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic16 _ _ fact287 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1037 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic16 _ _ fact290 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1038 : ¬(CompactSpace (sp12)) :=
  propLogic16 _ _ fact293 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1039 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic16 _ _ fact294 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1040 : ¬(PrespectralSpace (sp12)) :=
  propLogic16 _ _ fact295 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1041 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic16 _ _ fact296 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1042 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic16 _ _ fact298 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1043 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2152 : Nonempty (sp32) := condition427
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1044 : ¬(Finite (sp12)) :=
  propLogic16 _ _ fact301 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1045 : ¬(Countable (sp12)) :=
  propLogic16 _ _ fact305 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1046 : FirstCountableTopology (sp12) :=
  propLogic6 _ _ fact307 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1047 : ¬(SecondCountableTopology (sp12)) :=
  propLogic16 _ _ fact312 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1048 : BaireSpace (sp12) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1049 : T0Space (sp12) :=
  propLogic6 _ _ fact315 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1050 : TopologyByExample.TDSpace (sp28) :=
  propLogic30 _ _ _ fact273 Shared03.fact442 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1051 : ¬(T1Space (sp28)) :=
  propLogic28 _ _ _ Shared03.fact446 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1052 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact427 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1053 : ¬(T2Space (sp28)) :=
  propLogic28 _ _ _ Shared03.fact448 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1054 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact419 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1055 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact449 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1056 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact439 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1057 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic27 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1058 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic27 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1059 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic27 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1060 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic27 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1061 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic27 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1062 : ¬(CompactSpace (sp28)) :=
  propLogic27 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1063 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic27 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1064 : ¬(PrespectralSpace (sp28)) :=
  propLogic27 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1065 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1066 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic27 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1067 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic27 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1068 : ¬(Finite (sp28)) :=
  propLogic27 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1069 : ¬(Countable (sp28)) :=
  propLogic27 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1070 : FirstCountableTopology (sp28) :=
  propLogic30 _ _ _ fact306 Shared03.fact425 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1071 : ¬(SecondCountableTopology (sp28)) :=
  propLogic27 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1072 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact1073 : BaireSpace (sp28) :=
  propLogic30 _ _ _ fact1072 Shared03.fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1074 : T0Space (sp28) :=
  propLogic30 _ _ _ fact314 Shared03.fact444 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1075 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic16 _ _ fact340 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1076 : ¬(T1Space (sp5)) :=
  have _h2217 : Nonempty (sp16) := condition478
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1077 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2220 : Nonempty (sp16) := condition478
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1078 : ¬(T2Space (sp5)) :=
  have _h2223 : Nonempty (sp16) := condition478
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1079 : TopologyByExample.DSpace (sp5) :=
  propLogic6 _ _ fact346 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1080 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic16 _ _ fact347 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1081 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic16 _ _ fact348 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1082 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic15 _ _ fact349 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1083 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic23 _ _ _ fact350 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1084 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic16 _ _ fact351 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1085 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic16 _ _ fact352 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1086 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic16 _ _ fact356 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1087 : ¬(CompactSpace (sp5)) :=
  propLogic16 _ _ fact358 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1088 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic16 _ _ fact360 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1089 : ¬(PrespectralSpace (sp5)) :=
  propLogic16 _ _ fact362 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1090 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic16 _ _ fact364 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1091 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic16 _ _ fact366 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1092 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2252 : Nonempty (sp16) := condition478
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1093 : ¬(Finite (sp5)) :=
  propLogic16 _ _ fact368 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1094 : ¬(Countable (sp5)) :=
  propLogic16 _ _ fact370 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1095 : FirstCountableTopology (sp5) :=
  propLogic6 _ _ fact372 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1096 : ¬(SecondCountableTopology (sp5)) :=
  propLogic16 _ _ fact374 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1097 : BaireSpace (sp5) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1098 : T0Space (sp5) :=
  propLogic6 _ _ fact377 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1099 : TopologyByExample.TDSpace (sp20) :=
  propLogic6 _ _ fact402 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1100 : ¬(T1Space (sp20)) :=
  have _h2269 : Nonempty (sp47) := condition503
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1101 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2272 : Nonempty (sp47) := condition503
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1102 : ¬(T2Space (sp20)) :=
  have _h2275 : Nonempty (sp47) := condition503
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1103 : TopologyByExample.DSpace (sp20) :=
  propLogic6 _ _ fact406 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1104 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic16 _ _ fact407 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1105 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic16 _ _ fact408 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1106 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ fact409 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1107 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic23 _ _ _ fact410 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1108 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic16 _ _ fact411 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1109 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic16 _ _ fact412 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1110 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic16 _ _ fact413 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1111 : ¬(CompactSpace (sp20)) :=
  propLogic16 _ _ fact414 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1112 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic16 _ _ fact415 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1113 : ¬(PrespectralSpace (sp20)) :=
  propLogic16 _ _ fact416 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1114 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic16 _ _ fact417 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1115 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic16 _ _ fact418 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1116 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2304 : Nonempty (sp47) := condition503
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1117 : ¬(Finite (sp20)) :=
  propLogic16 _ _ fact420 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1118 : ¬(Countable (sp20)) :=
  propLogic16 _ _ fact421 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1119 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact422 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1120 : ¬(SecondCountableTopology (sp20)) :=
  propLogic16 _ _ fact423 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1121 : BaireSpace (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1122 : T0Space (sp20) :=
  propLogic6 _ _ fact425 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1123 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic14 _ _ _ Shared03.fact1209 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : ¬(T1Space (sp38)) :=
  propLogic14 _ _ _ Shared01.fact815 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic14 _ _ _ Shared01.fact803 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : ¬(T2Space (sp38)) :=
  propLogic14 _ _ _ Shared01.fact816 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1127 : TopologyByExample.DSpace (sp38) :=
  propLogic18 _ _ _ fact344 Shared03.fact1186 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1128 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1129 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic18 _ _ _ fact1128 Shared03.fact1216 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1130 : TopologyByExample.SoberSpace (sp38) :=
  propLogic18 _ _ _ fact288 Shared03.fact1207 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic20 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1132 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic20 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1133 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic20 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1134 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic20 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1135 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic20 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1136 : ¬(CompactSpace (sp38)) :=
  propLogic20 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1137 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic20 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1138 : ¬(PrespectralSpace (sp38)) :=
  propLogic20 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1139 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic14 _ _ _ Shared03.fact1172 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1140 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic20 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1141 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic20 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1142 : ¬(Finite (sp38)) :=
  propLogic20 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1143 : ¬(Countable (sp38)) :=
  propLogic20 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1144 : FirstCountableTopology (sp38) :=
  propLogic18 _ _ _ fact306 Shared03.fact1194 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1145 : ¬(SecondCountableTopology (sp38)) :=
  propLogic20 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1146 : BaireSpace (sp38) :=
  propLogic18 _ _ _ fact1072 Shared01.fact778 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1147 : T0Space (sp38) :=
  propLogic18 _ _ _ fact314 Shared03.fact1212 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1148 : TopologyByExample.TDSpace (sp58) :=
  propLogic9 _ _ _ fact273 Shared03.fact218 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1149 : ¬(T1Space (sp58)) :=
  have _h2371 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2372 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic25 _ _ _ Shared03.fact219 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1150 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2375 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2376 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic63 _ _ _ Shared03.fact213 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1151 : ¬(T2Space (sp58)) :=
  have _h2379 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2380 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic25 _ _ _ Shared03.fact220 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1152 : TopologyByExample.DSpace (sp58) :=
  propLogic9 _ _ _ fact344 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1153 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic9 _ _ _ fact1128 Shared03.fact222 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1154 : TopologyByExample.SoberSpace (sp58) :=
  propLogic9 _ _ _ fact288 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1155 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h2389 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2390 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact266 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1156 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h2393 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2394 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic31 _ _ _ _ _ fact274 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1157 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h2397 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2398 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact282 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1158 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h2401 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2402 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact286 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1159 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  have _h2405 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2406 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact289 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1160 : ¬(CompactSpace (sp58)) :=
  have _h2409 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2410 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact292 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1161 : ¬(LocallyCompactSpace (sp58)) :=
  have _h2413 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2414 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic59 _ _ _ fact285 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1162 : ¬(PrespectralSpace (sp58)) :=
  have _h2417 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2418 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact281 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1163 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h2421 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2422 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic29 _ _ _ _ _ Shared03.fact204 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1164 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h2425 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2426 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact297 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1165 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2429 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2430 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact280 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1166 : ¬(Finite (sp58)) :=
  have _h2433 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2434 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact300 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1167 : ¬(Countable (sp58)) :=
  have _h2437 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2438 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact304 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1168 : FirstCountableTopology (sp58) :=
  propLogic9 _ _ _ fact306 Shared03.fact212 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1169 : ¬(SecondCountableTopology (sp58)) :=
  have _h2443 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic21 _ _ fact311 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1170 : BaireSpace (sp58) :=
  have _h2446 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2447 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic58 _ _ _ _ _ _ _ fact1072 Shared03.fact207 Shared03.fact222 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1171 : T0Space (sp58) :=
  propLogic9 _ _ _ fact314 Shared03.fact217 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1172 : TopologyByExample.TDSpace (sp61) :=
  propLogic10 _ _ _ fact273 Shared03.fact441 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1173 : T1Space (sp61) :=
  propLogic10 _ _ _ fact272 Shared03.fact386 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1174 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2456 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2457 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic69 _ _ _ Shared03.fact426 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1175 : ¬(T2Space (sp61)) :=
  have _h2460 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2461 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact447 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1176 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic10 _ _ _ fact1128 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1177 : TopologyByExample.SoberSpace (sp61) :=
  propLogic10 _ _ _ fact288 Shared03.fact399 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1178 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h2468 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2469 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact389 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1179 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h2472 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2473 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic73 _ _ _ _ _ Shared03.fact431 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1180 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h2476 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2477 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact394 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1181 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h2480 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2481 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact393 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1182 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2484 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2485 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact387 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1183 : ¬(Finite (sp61)) :=
  have _h2488 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2489 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact420 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1184 : BaireSpace (sp61) :=
  have _h2492 : Nonempty TopologyByExample.HalfDisc := condition353
  have _h2493 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic67 _ _ _ _ _ _ _ fact1072 Shared03.fact398 Shared03.fact400 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1185 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic51 _ _ fact426 («conditional_rule.closed-extension-t-d» (X := (sp13)))
private theorem fact1186 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic51 _ _ fact431 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact1187 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1186 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1188 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic51 _ _ fact442 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact1189 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact1188 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1190 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp13)))
private theorem fact1191 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp13)) :=
  have _h2510 : Nonempty (sp32) := condition427
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp32)))
private theorem fact1192 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic21 _ _ fact1191 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp13)))
private theorem fact1193 : ¬(T2Space (sp2)) :=
  propLogic35 _ _ _ fact1190 fact1192 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1194 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic51 _ _ fact432 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact1195 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic51 _ _ fact433 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact1196 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic21 _ _ fact434 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact1197 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic98 _ _ _ fact435 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact1198 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic51 _ _ fact436 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact1199 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic51 _ _ fact437 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact1200 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic51 _ _ fact438 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact1201 : CompactSpace (sp2) :=
  propLogic47 _ _ fact439 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact1202 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic51 _ _ fact440 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact1203 : ¬(PrespectralSpace (sp2)) :=
  propLogic51 _ _ fact441 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact1204 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic51 _ _ fact443 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact1205 : PreconnectedSpace (sp2) :=
  propLogic5 _ _ fact1190 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1206 : ¬(SecondCountableTopology (sp2)) :=
  propLogic51 _ _ fact448 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact1207 : ¬(IndiscreteTopology (sp2)) :=
  propLogic3 _ _ fact1206 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp2)))
private theorem fact1208 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic32 _ _ _ fact1205 fact1207 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1209 : ¬(Finite (sp2)) :=
  propLogic51 _ _ fact445 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact1210 : ¬(Countable (sp2)) :=
  propLogic51 _ _ fact446 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact1211 : FirstCountableTopology (sp2) :=
  propLogic47 _ _ fact447 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact1212 : BaireSpace (sp2) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact1213 : T0Space (sp2) :=
  propLogic47 _ _ fact450 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact1214 : TopologyByExample.TDSpace (sp11) :=
  propLogic6 _ _ fact1050 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1215 : Nonempty (sp28) := by
  have h2558 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h2558
  have h2557 : Nonempty (sp28) := inferInstance
  exact h2557
private theorem fact1216 : ¬(T1Space (sp11)) :=
  have _h2559 : Nonempty (sp28) := condition1215
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact1217 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2562 : Nonempty (sp28) := condition1215
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact1218 : ¬(T2Space (sp11)) :=
  have _h2565 : Nonempty (sp28) := condition1215
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact1219 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic16 _ _ fact1054 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact1220 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic16 _ _ fact1055 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact1221 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic16 _ _ fact1056 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact1222 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic16 _ _ fact1057 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact1223 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic16 _ _ fact1058 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact1224 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic16 _ _ fact1059 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact1225 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic16 _ _ fact1060 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact1226 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic16 _ _ fact1061 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact1227 : CompactSpace (sp11) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact1228 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic16 _ _ fact1063 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact1229 : ¬(PrespectralSpace (sp11)) :=
  propLogic16 _ _ fact1064 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact1230 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic16 _ _ fact1065 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact1231 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic16 _ _ fact1066 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact1232 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2594 : Nonempty (sp28) := condition1215
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1233 : ¬(Finite (sp11)) :=
  propLogic16 _ _ fact1068 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact1234 : ¬(Countable (sp11)) :=
  propLogic16 _ _ fact1069 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact1235 : FirstCountableTopology (sp11) :=
  propLogic6 _ _ fact1070 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact1236 : ¬(SecondCountableTopology (sp11)) :=
  propLogic16 _ _ fact1071 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact1237 : BaireSpace (sp11) :=
  propLogic6 _ _ fact1073 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact1238 : T0Space (sp11) :=
  propLogic6 _ _ fact1074 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact1239 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic51 _ _ fact476 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1240 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1239 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1241 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic51 _ _ fact493 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1242 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1241 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1243 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1244 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2621 : Nonempty (sp16) := condition478
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp16)))
private theorem fact1245 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic21 _ _ fact1244 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1246 : ¬(T2Space (sp1)) :=
  propLogic35 _ _ _ fact1243 fact1245 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1247 : TopologyByExample.DSpace (sp1) :=
  propLogic47 _ _ fact482 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1248 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic51 _ _ fact483 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1249 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic51 _ _ fact484 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic21 _ _ fact485 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1251 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ fact486 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1252 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic51 _ _ fact487 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1253 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic51 _ _ fact488 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1254 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic51 _ _ fact489 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1255 : CompactSpace (sp1) :=
  propLogic47 _ _ fact490 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1256 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic51 _ _ fact491 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1257 : ¬(PrespectralSpace (sp1)) :=
  propLogic51 _ _ fact492 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1258 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic51 _ _ fact494 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1259 : PreconnectedSpace (sp1) :=
  propLogic5 _ _ fact1243 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1260 : ¬(SecondCountableTopology (sp1)) :=
  propLogic51 _ _ fact499 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1261 : ¬(IndiscreteTopology (sp1)) :=
  propLogic3 _ _ fact1260 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1262 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic32 _ _ _ fact1259 fact1261 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1263 : ¬(Finite (sp1)) :=
  propLogic51 _ _ fact496 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1264 : ¬(Countable (sp1)) :=
  propLogic51 _ _ fact497 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1265 : FirstCountableTopology (sp1) :=
  propLogic47 _ _ fact498 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1266 : BaireSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1267 : T0Space (sp1) :=
  propLogic47 _ _ fact501 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1268 : TopologyByExample.TDSpace (sp8) :=
  propLogic47 _ _ fact502 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1269 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp25)))
private theorem fact1270 : PreconnectedSpace (sp8) :=
  propLogic5 _ _ fact1269 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp8)))
private theorem fact1271 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic17 _ («conditional_rule.closed-extension-isolated-point» (X := (sp25)))
private theorem fact1272 : PreconnectedSpace (sp25) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (sp47)))
private theorem fact1273 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1274 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact1273 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1275 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic32 _ _ _ fact262 fact1274 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1276 : ¬(TotallyDisconnectedSpace (sp47)) :=
  propLogic27 _ _ _ fact1275 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1277 : ¬(TopologyByExample.HasDispersionPoint (sp25)) :=
  propLogic119 _ _ fact1276 («conditional_rule.open-extension-dispersion-point» (X := (sp47)))
private theorem fact1278 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1279 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic120 _ _ _ fact1278 fact308 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1280 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact1279 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1281 : ¬(CompletelyNormalSpace (sp47)) :=
  propLogic27 _ _ _ fact1280 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1282 : ¬(CompletelyNormalSpace (sp25)) :=
  propLogic16 _ _ fact1281 («conditional_rule.open-extension-completely-normal» (X := (sp47)))
private theorem fact1283 : ¬(TopologyByExample.BiconnectedSpace (sp25)) :=
  propLogic121 _ _ _ _ fact504 fact1277 fact1282 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp25)) (h1 := h1) (h3 := h3))
private theorem fact1284 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic122 _ _ _ fact1272 fact1283 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp25)))
private theorem fact1285 : ¬(Subsingleton (sp8)) :=
  propLogic1 _ _ fact1284 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp8)))
private theorem fact1286 : ¬(T1Space (sp8)) :=
  propLogic74 _ _ _ _ fact1270 fact1271 fact1285 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp8)))
private theorem fact1287 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic51 _ _ fact518 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1288 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic1 _ _ fact1287 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp25)) :=
  have _h2710 : Nonempty (sp47) := condition503
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1290 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic21 _ _ fact1289 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp25)))
private theorem fact1291 : ¬(T2Space (sp8)) :=
  propLogic35 _ _ _ fact1269 fact1290 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1292 : TopologyByExample.DSpace (sp8) :=
  propLogic47 _ _ fact507 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1293 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic51 _ _ fact508 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1294 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic51 _ _ fact509 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1295 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic21 _ _ fact510 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1296 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic98 _ _ _ fact511 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1297 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic51 _ _ fact512 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1298 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic51 _ _ fact513 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1299 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic51 _ _ fact514 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1300 : CompactSpace (sp8) :=
  propLogic47 _ _ fact515 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1301 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic51 _ _ fact516 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1302 : ¬(PrespectralSpace (sp8)) :=
  propLogic51 _ _ fact517 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic51 _ _ fact519 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1304 : ¬(SecondCountableTopology (sp8)) :=
  propLogic51 _ _ fact524 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1305 : ¬(IndiscreteTopology (sp8)) :=
  propLogic3 _ _ fact1304 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp8)))
private theorem fact1306 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic32 _ _ _ fact1270 fact1305 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp8)))
private theorem fact1307 : ¬(Finite (sp8)) :=
  propLogic51 _ _ fact521 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1308 : ¬(Countable (sp8)) :=
  propLogic51 _ _ fact522 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1309 : FirstCountableTopology (sp8) :=
  propLogic47 _ _ fact523 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1310 : BaireSpace (sp8) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1311 : T0Space (sp8) :=
  propLogic47 _ _ fact526 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1312 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic16 _ _ fact1123 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1313 : Nonempty (sp38) := by
  have h2758 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h2758
  have h2757 : Nonempty (sp38) := inferInstance
  exact h2757
private theorem fact1314 : ¬(T1Space (sp19)) :=
  have _h2759 : Nonempty (sp38) := condition1313
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact1315 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2762 : Nonempty (sp38) := condition1313
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact1316 : ¬(T2Space (sp19)) :=
  have _h2765 : Nonempty (sp38) := condition1313
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact1317 : TopologyByExample.DSpace (sp19) :=
  propLogic6 _ _ fact1127 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact1318 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic6 _ _ fact1129 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact1319 : TopologyByExample.SoberSpace (sp19) :=
  propLogic6 _ _ fact1130 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact1320 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic16 _ _ fact1131 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact1321 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic16 _ _ fact1132 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact1322 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic16 _ _ fact1133 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact1323 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic16 _ _ fact1134 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact1324 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic16 _ _ fact1135 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact1325 : CompactSpace (sp19) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact1326 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic16 _ _ fact1137 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact1327 : ¬(PrespectralSpace (sp19)) :=
  propLogic16 _ _ fact1138 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact1328 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic16 _ _ fact1139 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact1329 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic16 _ _ fact1140 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact1330 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2794 : Nonempty (sp38) := condition1313
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1331 : ¬(Finite (sp19)) :=
  propLogic16 _ _ fact1142 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact1332 : ¬(Countable (sp19)) :=
  propLogic16 _ _ fact1143 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact1333 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact1144 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact1334 : ¬(SecondCountableTopology (sp19)) :=
  propLogic16 _ _ fact1145 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact1335 : BaireSpace (sp19) :=
  propLogic6 _ _ fact1146 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact1336 : T0Space (sp19) :=
  propLogic6 _ _ fact1147 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact1337 : TopologyByExample.TDSpace (sp34) :=
  propLogic6 _ _ fact1172 («conditional_rule.open-extension-t-d» (X := (sp61)))
private theorem fact1338 : ¬(T1Space (sp34)) :=
  have _h2811 : Nonempty (sp61) := condition477
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h2814 : Nonempty (sp61) := condition477
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1340 : ¬(T2Space (sp34)) :=
  have _h2817 : Nonempty (sp61) := condition477
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1341 : TopologyByExample.DSpace (sp34) :=
  propLogic6 _ _ fact345 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1342 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic6 _ _ fact1176 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1343 : TopologyByExample.SoberSpace (sp34) :=
  propLogic6 _ _ fact1177 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic16 _ _ fact1178 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1345 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic16 _ _ fact1179 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic16 _ _ fact1180 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic16 _ _ fact1181 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1348 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic16 _ _ fact355 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1349 : CompactSpace (sp34) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1350 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic16 _ _ fact359 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1351 : ¬(PrespectralSpace (sp34)) :=
  propLogic16 _ _ fact361 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1352 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic16 _ _ fact363 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic16 _ _ fact365 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1354 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h2846 : Nonempty (sp61) := condition477
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1355 : ¬(Finite (sp34)) :=
  propLogic16 _ _ fact1183 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1356 : ¬(Countable (sp34)) :=
  propLogic16 _ _ fact369 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1357 : FirstCountableTopology (sp34) :=
  propLogic6 _ _ fact371 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1358 : ¬(SecondCountableTopology (sp34)) :=
  propLogic16 _ _ fact373 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1359 : BaireSpace (sp34) :=
  propLogic6 _ _ fact1184 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1360 : T0Space (sp34) :=
  propLogic6 _ _ fact376 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1361 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic16 _ _ fact527 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1362 : Nonempty (sp59) := by
  have h2865 : Nonempty TopologyByExample.Helly.Space := condition561
  let : Nonempty TopologyByExample.Helly.Space := h2865
  have h2866 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2866
  have h2864 : Nonempty (sp59) := inferInstance
  exact h2864
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1363 : Nonempty (sp14) := by
  have h2867 : Nonempty (sp59) := condition1362
  let : Nonempty (sp59) := h2867
  have h2863 : Nonempty (sp14) := inferInstance
  exact h2863
private theorem fact1364 : ¬(T1Space (sp3)) :=
  have _h2868 : Nonempty (sp14) := condition1363
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1365 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2871 : Nonempty (sp14) := condition1363
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1366 : ¬(T2Space (sp3)) :=
  have _h2874 : Nonempty (sp14) := condition1363
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1367 : TopologyByExample.DSpace (sp3) :=
  propLogic6 _ _ fact535 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1368 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic16 _ _ fact536 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1369 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic16 _ _ fact537 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1370 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic15 _ _ fact538 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1371 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic23 _ _ _ fact539 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1372 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic16 _ _ fact540 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1373 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic16 _ _ fact541 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1374 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic6 _ _ fact548 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1375 : CompactSpace (sp3) :=
  propLogic6 _ _ fact550 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1376 : LocallyCompactSpace (sp3) :=
  propLogic6 _ _ fact552 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1377 : ¬(PrespectralSpace (sp3)) :=
  propLogic16 _ _ fact563 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1378 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic16 _ _ fact565 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1379 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic16 _ _ fact567 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1380 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2903 : Nonempty (sp14) := condition1363
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1381 : ¬(Finite (sp3)) :=
  propLogic16 _ _ fact569 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1382 : ¬(Countable (sp3)) :=
  propLogic16 _ _ fact571 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1383 : FirstCountableTopology (sp3) :=
  propLogic6 _ _ fact574 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1384 : ¬(SecondCountableTopology (sp3)) :=
  propLogic16 _ _ fact578 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1385 : BaireSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1386 : T0Space (sp3) :=
  propLogic6 _ _ fact582 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1387 : TopologyByExample.TDSpace (sp17) :=
  propLogic6 _ _ fact619 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1388 : Nonempty (sp42) := by
  have h2921 : Nonempty TopologyByExample.Helly.Space := condition561
  let : Nonempty TopologyByExample.Helly.Space := h2921
  have h2920 : Nonempty (sp42) := inferInstance
  exact h2920
private theorem fact1389 : ¬(T1Space (sp17)) :=
  have _h2922 : Nonempty (sp42) := condition1388
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2925 : Nonempty (sp42) := condition1388
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1391 : ¬(T2Space (sp17)) :=
  have _h2928 : Nonempty (sp42) := condition1388
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1392 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact623 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic16 _ _ fact624 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic16 _ _ fact625 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic15 _ _ fact626 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1396 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic23 _ _ _ fact627 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic16 _ _ fact628 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic16 _ _ fact629 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1399 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic6 _ _ fact630 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1400 : CompactSpace (sp17) :=
  propLogic6 _ _ fact631 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1401 : LocallyCompactSpace (sp17) :=
  propLogic6 _ _ fact632 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1402 : ¬(PrespectralSpace (sp17)) :=
  propLogic16 _ _ fact633 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1403 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic16 _ _ fact634 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic16 _ _ fact635 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2957 : Nonempty (sp42) := condition1388
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1406 : ¬(Finite (sp17)) :=
  propLogic16 _ _ fact637 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1407 : ¬(Countable (sp17)) :=
  propLogic16 _ _ fact638 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1408 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact639 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1409 : ¬(SecondCountableTopology (sp17)) :=
  propLogic16 _ _ fact640 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1410 : BaireSpace (sp17) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1411 : T0Space (sp17) :=
  propLogic6 _ _ fact642 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1412 : TopologyByExample.TDSpace (sp57) :=
  propLogic9 _ _ _ fact583 Shared03.fact218 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1413 : ¬(T1Space (sp57)) :=
  have _h2974 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h2975 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic25 _ _ _ Shared03.fact219 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2978 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h2979 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic63 _ _ _ Shared03.fact213 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1415 : ¬(T2Space (sp57)) :=
  have _h2982 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h2983 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic25 _ _ _ Shared03.fact220 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1416 : TopologyByExample.DSpace (sp57) :=
  propLogic9 _ _ _ fact533 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1417 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact553 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1418 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic9 _ _ _ fact1417 Shared03.fact222 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1419 : TopologyByExample.SoberSpace (sp57) :=
  propLogic9 _ _ _ fact608 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1420 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h2994 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h2995 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact595 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1421 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h2998 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h2999 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic31 _ _ _ _ _ fact597 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1422 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h3002 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3003 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact600 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1423 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h3006 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3007 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact599 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1424 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic9 _ _ _ fact546 Shared03.fact208 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1425 : CompactSpace (sp57) :=
  propLogic9 _ _ _ fact542 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1426 : LocallyCompactSpace (sp57) :=
  propLogic9 _ _ _ fact545 Shared03.fact207 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1427 : ¬(PrespectralSpace (sp57)) :=
  have _h3016 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3017 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact560 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1428 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h3020 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3021 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic29 _ _ _ _ _ Shared03.fact204 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1429 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h3024 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3025 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact609 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1430 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h3028 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3029 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact559 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1431 : ¬(Finite (sp57)) :=
  have _h3032 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3033 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact612 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1432 : ¬(Countable (sp57)) :=
  have _h3036 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3037 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic13 _ _ _ fact593 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1433 : FirstCountableTopology (sp57) :=
  propLogic9 _ _ _ fact572 Shared03.fact212 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1434 : ¬(SecondCountableTopology (sp57)) :=
  have _h3042 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic21 _ _ fact576 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1435 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact542 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1436 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact1435 fact544 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1437 : BaireSpace (sp57) :=
  have _h3049 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3050 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition893
  propLogic58 _ _ _ _ _ _ _ fact1436 Shared03.fact207 Shared03.fact222 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1438 : T0Space (sp57) :=
  propLogic9 _ _ _ fact580 Shared03.fact217 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1439 : TopologyByExample.TDSpace (sp59) :=
  propLogic10 _ _ _ fact583 Shared03.fact441 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1440 : T1Space (sp59) :=
  propLogic10 _ _ _ fact532 Shared03.fact386 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1441 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h3059 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3060 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic69 _ _ _ Shared03.fact426 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1442 : ¬(T2Space (sp59)) :=
  have _h3063 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3064 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact447 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1443 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic10 _ _ _ fact1417 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1444 : TopologyByExample.SoberSpace (sp59) :=
  propLogic10 _ _ _ fact608 Shared03.fact399 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1445 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h3071 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3072 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact389 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1446 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h3075 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3076 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic73 _ _ _ _ _ Shared03.fact431 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1447 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h3079 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3080 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact394 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1448 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h3083 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3084 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact393 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1449 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h3087 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3088 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact387 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1450 : ¬(Finite (sp59)) :=
  have _h3091 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3092 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic14 _ _ _ Shared03.fact420 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1451 : BaireSpace (sp59) :=
  have _h3095 : Nonempty TopologyByExample.Helly.Space := condition561
  have _h3096 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition354
  propLogic67 _ _ _ _ _ _ _ fact1436 Shared03.fact398 Shared03.fact400 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1452 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic16 _ _ fact643 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1453 : ¬(T1Space (sp40)) :=
  have _h3101 : Nonempty (sp65) := condition765
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1454 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h3104 : Nonempty (sp65) := condition765
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1455 : ¬(T2Space (sp40)) :=
  have _h3107 : Nonempty (sp65) := condition765
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1456 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic16 _ _ fact647 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1457 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic16 _ _ fact648 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1458 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic16 _ _ fact649 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1459 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic15 _ _ fact650 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1460 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic23 _ _ _ fact651 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1461 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic16 _ _ fact652 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1462 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic16 _ _ fact653 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1463 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic16 _ _ fact654 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1464 : ¬(CompactSpace (sp40)) :=
  propLogic16 _ _ fact655 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1465 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic16 _ _ fact656 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1466 : ¬(PrespectralSpace (sp40)) :=
  propLogic16 _ _ fact657 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1467 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic6 _ _ fact659 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1468 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic16 _ _ fact660 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1469 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h3136 : Nonempty (sp65) := condition765
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1470 : ¬(Finite (sp40)) :=
  propLogic16 _ _ fact662 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1471 : ¬(Countable (sp40)) :=
  propLogic16 _ _ fact663 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1472 : FirstCountableTopology (sp40) :=
  propLogic6 _ _ fact664 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1473 : ¬(SecondCountableTopology (sp40)) :=
  propLogic16 _ _ fact665 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1474 : BaireSpace (sp40) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1475 : T0Space (sp40) :=
  propLogic6 _ _ fact667 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1476 : TopologyByExample.TDSpace (sp56) :=
  propLogic18 _ _ _ fact273 Shared03.fact440 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1477 : ¬(T1Space (sp56)) :=
  propLogic14 _ _ _ Shared03.fact445 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1478 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact479 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1479 : ¬(T2Space (sp56)) :=
  propLogic14 _ _ _ Shared03.fact490 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1480 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact418 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1481 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact437 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1482 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact438 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1483 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic20 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1484 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact475 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1485 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic20 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1486 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic20 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1487 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic20 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1488 : ¬(CompactSpace (sp56)) :=
  propLogic20 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1489 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic20 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1490 : ¬(PrespectralSpace (sp56)) :=
  propLogic20 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1491 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic18 _ _ _ fact658 Shared01.fact256 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1492 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic20 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1493 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact498 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1494 : ¬(Finite (sp56)) :=
  propLogic14 _ _ _ Shared03.fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1495 : ¬(Countable (sp56)) :=
  propLogic14 _ _ _ Shared03.fact472 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1496 : FirstCountableTopology (sp56) :=
  propLogic18 _ _ _ fact306 Shared03.fact422 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1497 : ¬(SecondCountableTopology (sp56)) :=
  propLogic14 _ _ _ Shared03.fact434 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1498 : BaireSpace (sp56) :=
  propLogic18 _ _ _ fact1072 Shared03.fact396 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1499 : T0Space (sp56) :=
  propLogic18 _ _ _ fact314 Shared03.fact436 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1500 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic16 _ _ fact692 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1501 : ¬(T1Space (sp26)) :=
  have _h3201 : Nonempty (sp50) := condition790
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1502 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h3204 : Nonempty (sp50) := condition790
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1503 : ¬(T2Space (sp26)) :=
  have _h3207 : Nonempty (sp50) := condition790
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1504 : TopologyByExample.DSpace (sp26) :=
  propLogic6 _ _ fact696 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1505 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic16 _ _ fact697 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1506 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic16 _ _ fact698 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1507 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic15 _ _ fact699 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1508 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic23 _ _ _ fact700 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1509 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic16 _ _ fact701 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1510 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic16 _ _ fact702 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1511 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic16 _ _ fact703 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1512 : ¬(CompactSpace (sp26)) :=
  propLogic16 _ _ fact704 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1513 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic16 _ _ fact705 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1514 : ¬(PrespectralSpace (sp26)) :=
  propLogic16 _ _ fact706 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1515 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic6 _ _ fact707 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic16 _ _ fact708 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1517 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h3236 : Nonempty (sp50) := condition790
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1518 : ¬(Finite (sp26)) :=
  propLogic16 _ _ fact710 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1519 : ¬(Countable (sp26)) :=
  propLogic16 _ _ fact711 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1520 : FirstCountableTopology (sp26) :=
  propLogic6 _ _ fact712 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1521 : ¬(SecondCountableTopology (sp26)) :=
  propLogic16 _ _ fact713 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1522 : BaireSpace (sp26) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1523 : T0Space (sp26) :=
  propLogic6 _ _ fact715 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1524 : TopologyByExample.TDSpace (sp53) :=
  propLogic6 _ _ fact740 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact1525 : ¬(T1Space (sp53)) :=
  have _h3253 : Nonempty (sp70) := condition815
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h3256 : Nonempty (sp70) := condition815
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1527 : ¬(T2Space (sp53)) :=
  have _h3259 : Nonempty (sp70) := condition815
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1528 : TopologyByExample.DSpace (sp53) :=
  propLogic6 _ _ fact744 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1529 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic16 _ _ fact745 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1530 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic16 _ _ fact746 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1531 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic15 _ _ fact747 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1532 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic23 _ _ _ fact748 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1533 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic16 _ _ fact749 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1534 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic16 _ _ fact750 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1535 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic16 _ _ fact751 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1536 : ¬(CompactSpace (sp53)) :=
  propLogic16 _ _ fact752 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1537 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic16 _ _ fact753 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1538 : ¬(PrespectralSpace (sp53)) :=
  propLogic16 _ _ fact754 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1539 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic6 _ _ fact755 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1540 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic16 _ _ fact756 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h3288 : Nonempty (sp70) := condition815
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1542 : ¬(Finite (sp53)) :=
  propLogic16 _ _ fact758 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1543 : ¬(Countable (sp53)) :=
  propLogic16 _ _ fact759 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1544 : FirstCountableTopology (sp53) :=
  propLogic6 _ _ fact760 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1545 : ¬(SecondCountableTopology (sp53)) :=
  propLogic16 _ _ fact761 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1546 : BaireSpace (sp53) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1547 : T0Space (sp53) :=
  propLogic6 _ _ fact763 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1548 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact382 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1549 : ¬(T1Space (sp64)) :=
  propLogic25 _ _ _ Shared01.fact337 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic25 _ _ _ Shared01.fact335 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1551 : ¬(T2Space (sp64)) :=
  propLogic25 _ _ _ Shared01.fact338 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1552 : TopologyByExample.DSpace (sp64) :=
  propLogic54 _ _ _ fact344 Shared03.fact1185 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1553 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic54 _ _ _ fact1128 Shared03.fact1215 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1554 : TopologyByExample.SoberSpace (sp64) :=
  propLogic54 _ _ _ fact288 Shared03.fact1206 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1555 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic13 _ _ _ fact266 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1556 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic13 _ _ _ fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1557 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic13 _ _ _ fact282 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1558 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic13 _ _ _ fact286 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1559 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic13 _ _ _ fact289 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1560 : ¬(CompactSpace (sp64)) :=
  propLogic13 _ _ _ fact292 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1561 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic13 _ _ _ fact285 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1562 : ¬(PrespectralSpace (sp64)) :=
  propLogic13 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1563 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic54 _ _ _ fact658 Shared03.fact968 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1564 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic13 _ _ _ fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1565 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic13 _ _ _ fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1566 : ¬(Finite (sp64)) :=
  propLogic13 _ _ _ fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1567 : ¬(Countable (sp64)) :=
  propLogic13 _ _ _ fact304 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1568 : FirstCountableTopology (sp64) :=
  propLogic54 _ _ _ fact306 Shared03.fact1193 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1569 : ¬(SecondCountableTopology (sp64)) :=
  propLogic13 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1570 : BaireSpace (sp64) :=
  propLogic54 _ _ _ fact1072 Shared01.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1571 : T0Space (sp64) :=
  propLogic54 _ _ _ fact314 Shared03.fact384 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1572 : TopologyByExample.TDSpace (sp67) :=
  propLogic47 _ _ fact273 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1573 : ¬(T1Space (sp67)) :=
  have _h3353 : Nonempty TopologyByExample.HalfDisc := condition353
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1574 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h3356 : Nonempty TopologyByExample.HalfDisc := condition353
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1575 : ¬(T2Space (sp67)) :=
  have _h3359 : Nonempty TopologyByExample.HalfDisc := condition353
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1576 : TopologyByExample.DSpace (sp67) :=
  propLogic47 _ _ fact344 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1577 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic47 _ _ fact1128 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1578 : TopologyByExample.SoberSpace (sp67) :=
  propLogic47 _ _ fact288 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1579 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic21 _ _ fact266 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1580 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic98 _ _ _ fact274 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1581 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic51 _ _ fact282 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1582 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic51 _ _ fact286 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1583 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic51 _ _ fact289 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1584 : ¬(CompactSpace (sp67)) :=
  propLogic51 _ _ fact292 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1585 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic51 _ _ fact285 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1586 : ¬(PrespectralSpace (sp67)) :=
  propLogic51 _ _ fact281 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1587 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic47 _ _ fact658 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1588 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic51 _ _ fact297 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1589 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h3388 : Nonempty TopologyByExample.HalfDisc := condition353
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1590 : ¬(Finite (sp67)) :=
  propLogic51 _ _ fact300 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1591 : ¬(Countable (sp67)) :=
  propLogic51 _ _ fact304 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1592 : FirstCountableTopology (sp67) :=
  propLogic47 _ _ fact306 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1593 : ¬(SecondCountableTopology (sp67)) :=
  propLogic51 _ _ fact311 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1594 : BaireSpace (sp67) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1595 : T0Space (sp67) :=
  propLogic47 _ _ fact314 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1596 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic51 _ _ fact764 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1597 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic51 _ _ fact769 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1598 : ¬(T1Space (sp18)) :=
  propLogic1 _ _ fact1597 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp18)))
private theorem fact1599 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic51 _ _ fact770 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1600 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic3 _ _ fact1599 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp18)))
private theorem fact1601 : TopologyByExample.PathPreconnectedSpace (sp18) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact1602 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h3417 : Nonempty (sp65) := condition765
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1603 : ¬(TopologyByExample.ArcConnectedSpace (sp18)) :=
  propLogic21 _ _ fact1602 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact1604 : ¬(T2Space (sp18)) :=
  propLogic35 _ _ _ fact1601 fact1603 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp18)))
private theorem fact1605 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic51 _ _ fact771 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1606 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic21 _ _ fact772 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1607 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic98 _ _ _ fact773 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1608 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic51 _ _ fact774 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1609 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic51 _ _ fact775 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1610 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic51 _ _ fact776 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1611 : CompactSpace (sp18) :=
  propLogic47 _ _ fact777 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1612 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic51 _ _ fact778 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1613 : ¬(PrespectralSpace (sp18)) :=
  propLogic51 _ _ fact779 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1614 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic47 _ _ fact780 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1615 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic51 _ _ fact781 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1616 : PreconnectedSpace (sp18) :=
  propLogic5 _ _ fact1601 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp18)))
private theorem fact1617 : ¬(SecondCountableTopology (sp18)) :=
  propLogic51 _ _ fact786 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1618 : ¬(IndiscreteTopology (sp18)) :=
  propLogic3 _ _ fact1617 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp18)))
private theorem fact1619 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic32 _ _ _ fact1616 fact1618 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp18)))
private theorem fact1620 : ¬(Finite (sp18)) :=
  propLogic51 _ _ fact783 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1621 : ¬(Countable (sp18)) :=
  propLogic51 _ _ fact784 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1622 : FirstCountableTopology (sp18) :=
  propLogic47 _ _ fact785 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1623 : BaireSpace (sp18) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1624 : T0Space (sp18) :=
  propLogic47 _ _ fact788 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1625 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ fact1476 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1626 : Nonempty (sp56) := by
  have h3465 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h3465
  have h3464 : Nonempty (sp56) := inferInstance
  exact h3464
private theorem fact1627 : ¬(T1Space (sp31)) :=
  have _h3466 : Nonempty (sp56) := condition1626
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact1628 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h3469 : Nonempty (sp56) := condition1626
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact1629 : ¬(T2Space (sp31)) :=
  have _h3472 : Nonempty (sp56) := condition1626
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact1630 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic16 _ _ fact1480 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact1631 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic16 _ _ fact1481 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact1632 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic16 _ _ fact1482 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact1633 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic16 _ _ fact1483 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact1634 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic16 _ _ fact1484 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact1635 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic16 _ _ fact1485 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact1636 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic16 _ _ fact1486 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact1637 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic16 _ _ fact1487 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact1638 : CompactSpace (sp31) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact1639 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic16 _ _ fact1489 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact1640 : ¬(PrespectralSpace (sp31)) :=
  propLogic16 _ _ fact1490 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact1641 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic6 _ _ fact1491 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact1642 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic16 _ _ fact1492 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact1643 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h3501 : Nonempty (sp56) := condition1626
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1644 : ¬(Finite (sp31)) :=
  propLogic16 _ _ fact1494 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact1645 : ¬(Countable (sp31)) :=
  propLogic16 _ _ fact1495 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact1646 : FirstCountableTopology (sp31) :=
  propLogic6 _ _ fact1496 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact1647 : ¬(SecondCountableTopology (sp31)) :=
  propLogic16 _ _ fact1497 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact1648 : BaireSpace (sp31) :=
  propLogic6 _ _ fact1498 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact1649 : T0Space (sp31) :=
  propLogic6 _ _ fact1499 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact1650 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic51 _ _ fact789 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1651 : ¬(T1Space (sp10)) :=
  propLogic1 _ _ fact1650 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp10)))
private theorem fact1652 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic51 _ _ fact795 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1653 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic3 _ _ fact1652 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp10)))
private theorem fact1654 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp29)))
private theorem fact1655 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp29)) :=
  have _h3528 : Nonempty (sp50) := condition790
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp50)))
private theorem fact1656 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic21 _ _ fact1655 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp29)))
private theorem fact1657 : ¬(T2Space (sp10)) :=
  propLogic35 _ _ _ fact1654 fact1656 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1658 : TopologyByExample.DSpace (sp10) :=
  propLogic47 _ _ fact794 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1659 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic51 _ _ fact796 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1660 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic21 _ _ fact797 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1661 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic98 _ _ _ fact798 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1662 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic51 _ _ fact799 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1663 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic51 _ _ fact800 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1664 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic51 _ _ fact801 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1665 : CompactSpace (sp10) :=
  propLogic47 _ _ fact802 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1666 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic51 _ _ fact803 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1667 : ¬(PrespectralSpace (sp10)) :=
  propLogic51 _ _ fact804 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1668 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic47 _ _ fact805 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1669 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic51 _ _ fact806 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1670 : PreconnectedSpace (sp10) :=
  propLogic5 _ _ fact1654 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp10)))
private theorem fact1671 : ¬(SecondCountableTopology (sp10)) :=
  propLogic51 _ _ fact811 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1672 : ¬(IndiscreteTopology (sp10)) :=
  propLogic3 _ _ fact1671 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp10)))
private theorem fact1673 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic32 _ _ _ fact1670 fact1672 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp10)))
private theorem fact1674 : ¬(Finite (sp10)) :=
  propLogic51 _ _ fact808 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1675 : ¬(Countable (sp10)) :=
  propLogic51 _ _ fact809 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1676 : FirstCountableTopology (sp10) :=
  propLogic47 _ _ fact810 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1677 : BaireSpace (sp10) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1678 : T0Space (sp10) :=
  propLogic47 _ _ fact813 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1679 : TopologyByExample.TDSpace (sp30) :=
  propLogic47 _ _ fact814 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1680 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1681 : PreconnectedSpace (sp30) :=
  propLogic5 _ _ fact1680 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp30)))
private theorem fact1682 : TopologyByExample.HasIsolatedPoint (sp30) :=
  propLogic17 _ («conditional_rule.closed-extension-isolated-point» (X := (sp55)))
private theorem fact1683 : PreconnectedSpace (sp55) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (sp70)))
private theorem fact1684 : ¬(TotallyDisconnectedSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact209 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1685 : ¬(TopologyByExample.HasDispersionPoint (sp55)) :=
  propLogic119 _ _ fact1684 («conditional_rule.open-extension-dispersion-point» (X := (sp70)))
private theorem fact1686 : ¬(CompletelyNormalSpace (sp70)) :=
  propLogic14 _ _ _ Shared02.fact194 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1687 : ¬(CompletelyNormalSpace (sp55)) :=
  propLogic16 _ _ fact1686 («conditional_rule.open-extension-completely-normal» (X := (sp70)))
private theorem fact1688 : ¬(TopologyByExample.BiconnectedSpace (sp55)) :=
  propLogic121 _ _ _ _ fact816 fact1685 fact1687 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp55)) (h1 := h1) (h3 := h3))
private theorem fact1689 : ¬(TopologyByExample.BiconnectedSpace (sp30)) :=
  propLogic122 _ _ _ fact1683 fact1688 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp55)))
private theorem fact1690 : ¬(Subsingleton (sp30)) :=
  propLogic1 _ _ fact1689 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp30)))
private theorem fact1691 : ¬(T1Space (sp30)) :=
  propLogic74 _ _ _ _ fact1681 fact1682 fact1690 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp30)))
private theorem fact1692 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic51 _ _ fact820 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1693 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic3 _ _ fact1692 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp30)))
private theorem fact1694 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  have _h3607 : Nonempty (sp70) := condition815
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp70)))
private theorem fact1695 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic21 _ _ fact1694 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1696 : ¬(T2Space (sp30)) :=
  propLogic35 _ _ _ fact1680 fact1695 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1697 : TopologyByExample.DSpace (sp30) :=
  propLogic47 _ _ fact819 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1698 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic51 _ _ fact821 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1699 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic21 _ _ fact822 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1700 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic98 _ _ _ fact823 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1701 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic51 _ _ fact824 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1702 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic51 _ _ fact825 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1703 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic51 _ _ fact826 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1704 : CompactSpace (sp30) :=
  propLogic47 _ _ fact827 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1705 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic51 _ _ fact828 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1706 : ¬(PrespectralSpace (sp30)) :=
  propLogic51 _ _ fact829 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1707 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic47 _ _ fact830 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1708 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic51 _ _ fact831 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1709 : ¬(SecondCountableTopology (sp30)) :=
  propLogic51 _ _ fact836 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1710 : ¬(IndiscreteTopology (sp30)) :=
  propLogic3 _ _ fact1709 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp30)))
private theorem fact1711 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic32 _ _ _ fact1681 fact1710 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp30)))
private theorem fact1712 : ¬(Finite (sp30)) :=
  propLogic51 _ _ fact833 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1713 : ¬(Countable (sp30)) :=
  propLogic51 _ _ fact834 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1714 : FirstCountableTopology (sp30) :=
  propLogic47 _ _ fact835 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1715 : BaireSpace (sp30) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1716 : T0Space (sp30) :=
  propLogic47 _ _ fact838 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1717 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic16 _ _ fact1548 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1718 : Nonempty (sp64) := by
  have h3655 : Nonempty TopologyByExample.HalfDisc := condition353
  let : Nonempty TopologyByExample.HalfDisc := h3655
  have h3654 : Nonempty (sp64) := inferInstance
  exact h3654
private theorem fact1719 : ¬(T1Space (sp41)) :=
  have _h3656 : Nonempty (sp64) := condition1718
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact1720 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3659 : Nonempty (sp64) := condition1718
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact1721 : ¬(T2Space (sp41)) :=
  have _h3662 : Nonempty (sp64) := condition1718
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact1722 : TopologyByExample.DSpace (sp41) :=
  propLogic6 _ _ fact1552 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact1723 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic6 _ _ fact1553 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact1724 : TopologyByExample.SoberSpace (sp41) :=
  propLogic6 _ _ fact1554 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact1725 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic16 _ _ fact1555 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact1726 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic16 _ _ fact1556 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact1727 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic16 _ _ fact1557 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact1728 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic16 _ _ fact1558 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact1729 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic16 _ _ fact1559 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact1730 : CompactSpace (sp41) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact1731 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic16 _ _ fact1561 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact1732 : ¬(PrespectralSpace (sp41)) :=
  propLogic16 _ _ fact1562 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact1733 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact1563 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact1734 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic16 _ _ fact1564 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact1735 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3691 : Nonempty (sp64) := condition1718
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1736 : ¬(Finite (sp41)) :=
  propLogic16 _ _ fact1566 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact1737 : ¬(Countable (sp41)) :=
  propLogic16 _ _ fact1567 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact1738 : FirstCountableTopology (sp41) :=
  propLogic6 _ _ fact1568 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact1739 : ¬(SecondCountableTopology (sp41)) :=
  propLogic16 _ _ fact1569 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact1740 : BaireSpace (sp41) :=
  propLogic6 _ _ fact1570 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact1741 : T0Space (sp41) :=
  propLogic6 _ _ fact1571 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact1742 : TopologyByExample.TDSpace (sp68) :=
  propLogic6 _ _ fact273 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1743 : ¬(T1Space (sp68)) :=
  have _h3708 : Nonempty TopologyByExample.HalfDisc := condition353
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1744 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h3711 : Nonempty TopologyByExample.HalfDisc := condition353
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1745 : ¬(T2Space (sp68)) :=
  have _h3714 : Nonempty TopologyByExample.HalfDisc := condition353
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1746 : TopologyByExample.DSpace (sp68) :=
  propLogic6 _ _ fact344 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1747 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic6 _ _ fact1128 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1748 : TopologyByExample.SoberSpace (sp68) :=
  propLogic6 _ _ fact288 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1749 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic16 _ _ fact266 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1750 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic16 _ _ fact274 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1751 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic16 _ _ fact282 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1752 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic16 _ _ fact286 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1753 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic16 _ _ fact289 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1754 : CompactSpace (sp68) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1755 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic16 _ _ fact285 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1756 : ¬(PrespectralSpace (sp68)) :=
  propLogic16 _ _ fact281 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1757 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic6 _ _ fact658 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1758 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic16 _ _ fact297 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1759 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h3743 : Nonempty TopologyByExample.HalfDisc := condition353
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1760 : ¬(Finite (sp68)) :=
  propLogic16 _ _ fact300 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1761 : ¬(Countable (sp68)) :=
  propLogic16 _ _ fact304 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1762 : FirstCountableTopology (sp68) :=
  propLogic6 _ _ fact306 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1763 : ¬(SecondCountableTopology (sp68)) :=
  propLogic16 _ _ fact311 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1764 : BaireSpace (sp68) :=
  propLogic6 _ _ fact1072 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1765 : T0Space (sp68) :=
  propLogic6 _ _ fact314 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1766 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic16 _ _ fact839 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1767 : Nonempty (sp48) := by
  have h3761 : Nonempty TopologyByExample.Helly.Space := condition561
  let : Nonempty TopologyByExample.Helly.Space := h3761
  have h3760 : Nonempty (sp48) := inferInstance
  exact h3760
private theorem fact1768 : ¬(T1Space (sp24)) :=
  have _h3762 : Nonempty (sp48) := condition1767
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1769 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3765 : Nonempty (sp48) := condition1767
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1770 : ¬(T2Space (sp24)) :=
  have _h3768 : Nonempty (sp48) := condition1767
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1771 : TopologyByExample.DSpace (sp24) :=
  propLogic6 _ _ fact843 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1772 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic16 _ _ fact844 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1773 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic16 _ _ fact845 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1774 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic15 _ _ fact846 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1775 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic23 _ _ _ fact847 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1776 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic16 _ _ fact848 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1777 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic16 _ _ fact849 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1778 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic6 _ _ fact850 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1779 : CompactSpace (sp24) :=
  propLogic6 _ _ fact851 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1780 : LocallyCompactSpace (sp24) :=
  propLogic6 _ _ fact852 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1781 : ¬(PrespectralSpace (sp24)) :=
  propLogic16 _ _ fact853 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1782 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic6 _ _ fact855 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1783 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic16 _ _ fact856 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1784 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3797 : Nonempty (sp48) := condition1767
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1785 : ¬(Finite (sp24)) :=
  propLogic16 _ _ fact858 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1786 : ¬(Countable (sp24)) :=
  propLogic16 _ _ fact859 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1787 : FirstCountableTopology (sp24) :=
  propLogic6 _ _ fact860 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1788 : ¬(SecondCountableTopology (sp24)) :=
  propLogic16 _ _ fact861 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1789 : BaireSpace (sp24) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1790 : T0Space (sp24) :=
  propLogic6 _ _ fact863 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1791 : TopologyByExample.TDSpace (sp51) :=
  propLogic6 _ _ fact864 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1792 : Nonempty (sp69) := by
  have h3815 : Nonempty TopologyByExample.Helly.Space := condition561
  let : Nonempty TopologyByExample.Helly.Space := h3815
  have h3814 : Nonempty (sp69) := inferInstance
  exact h3814
private theorem fact1793 : ¬(T1Space (sp51)) :=
  have _h3816 : Nonempty (sp69) := condition1792
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1794 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3819 : Nonempty (sp69) := condition1792
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1795 : ¬(T2Space (sp51)) :=
  have _h3822 : Nonempty (sp69) := condition1792
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1796 : TopologyByExample.DSpace (sp51) :=
  propLogic6 _ _ fact868 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1797 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic16 _ _ fact869 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1798 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic16 _ _ fact870 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1799 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic15 _ _ fact871 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1800 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic23 _ _ _ fact872 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1801 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic16 _ _ fact873 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1802 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic16 _ _ fact874 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1803 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic6 _ _ fact875 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1804 : CompactSpace (sp51) :=
  propLogic6 _ _ fact876 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1805 : LocallyCompactSpace (sp51) :=
  propLogic6 _ _ fact877 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1806 : ¬(PrespectralSpace (sp51)) :=
  propLogic16 _ _ fact878 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1807 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic6 _ _ fact879 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1808 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic16 _ _ fact880 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1809 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3851 : Nonempty (sp69) := condition1792
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1810 : ¬(Finite (sp51)) :=
  propLogic16 _ _ fact882 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1811 : ¬(Countable (sp51)) :=
  propLogic16 _ _ fact883 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1812 : FirstCountableTopology (sp51) :=
  propLogic6 _ _ fact884 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1813 : ¬(SecondCountableTopology (sp51)) :=
  propLogic16 _ _ fact885 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1814 : BaireSpace (sp51) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1815 : T0Space (sp51) :=
  propLogic6 _ _ fact887 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1816 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic25 _ _ _ Shared03.fact382 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1817 : ¬(T1Space (sp63)) :=
  propLogic25 _ _ _ Shared01.fact337 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1818 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic25 _ _ _ Shared01.fact335 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1819 : ¬(T2Space (sp63)) :=
  propLogic25 _ _ _ Shared01.fact338 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1820 : TopologyByExample.DSpace (sp63) :=
  propLogic54 _ _ _ fact533 Shared03.fact1185 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1821 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic54 _ _ _ fact1417 Shared03.fact1215 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1822 : TopologyByExample.SoberSpace (sp63) :=
  propLogic54 _ _ _ fact608 Shared03.fact1206 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1823 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic13 _ _ _ fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1824 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic13 _ _ _ fact597 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1825 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic13 _ _ _ fact600 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1826 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic13 _ _ _ fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1827 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic54 _ _ _ fact546 Shared03.fact375 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1828 : CompactSpace (sp63) :=
  propLogic54 _ _ _ fact542 Shared03.fact368 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1829 : LocallyCompactSpace (sp63) :=
  propLogic54 _ _ _ fact545 Shared03.fact374 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1830 : ¬(PrespectralSpace (sp63)) :=
  propLogic13 _ _ _ fact560 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1831 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic54 _ _ _ fact854 Shared03.fact968 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1832 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic13 _ _ _ fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1833 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic13 _ _ _ fact559 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1834 : ¬(Finite (sp63)) :=
  propLogic13 _ _ _ fact612 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1835 : ¬(Countable (sp63)) :=
  propLogic13 _ _ _ fact593 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1836 : FirstCountableTopology (sp63) :=
  propLogic54 _ _ _ fact572 Shared03.fact1193 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1837 : ¬(SecondCountableTopology (sp63)) :=
  propLogic13 _ _ _ fact576 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1838 : BaireSpace (sp63) :=
  propLogic54 _ _ _ fact1436 Shared01.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1839 : T0Space (sp63) :=
  propLogic54 _ _ _ fact580 Shared03.fact384 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1840 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact392 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1841 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h3916 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h3916
private theorem fact1842 : ¬(T1Space (sp62)) :=
  have _h3917 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1841
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1843 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3920 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1841
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1844 : ¬(T2Space (sp62)) :=
  have _h3923 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1841
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1845 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact386 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1846 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact393 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1847 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact391 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1848 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic21 _ _ Shared00.fact378 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1849 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic98 _ _ _ Shared00.fact390 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1850 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact381 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1851 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact380 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1852 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic47 _ _ Shared00.fact385 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1853 : ¬(CompactSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact383 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1854 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact379 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1855 : ¬(PrespectralSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact384 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1856 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic47 _ _ Shared00.fact382 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1857 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic51 _ _ Shared00.fact389 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1858 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3952 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1841
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1859 : ¬(Finite (sp62)) :=
  propLogic51 _ _ Shared00.fact387 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1860 : ¬(Countable (sp62)) :=
  propLogic51 _ _ Shared00.fact377 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1861 : FirstCountableTopology (sp62) :=
  propLogic47 _ _ Shared00.fact388 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1862 : SecondCountableTopology (sp62) :=
  propLogic47 _ _ Shared00.fact376 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1863 : BaireSpace (sp62) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1864 : T0Space (sp62) :=
  propLogic47 _ _ Shared00.fact375 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1865 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3969 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3970 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3969
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3970
  have h3968 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3969
    let h_nonempty := h3970
    exact (inferInstance))
  exact h3968
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1866 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h3972 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h3972
private theorem fact1867 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3971 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1865
  have _h3973 : Nonempty TopologyByExample.TwoLimitSequence := condition1866
  propLogic13 _ _ _ Shared02.fact140 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1868 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h3976 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1865
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3976
  have h3977 : Nonempty TopologyByExample.TwoLimitSequence := condition1866
  let : Nonempty TopologyByExample.TwoLimitSequence := h3977
  have h3975 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h3975
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1869 : Nonempty TopologyByExample.Gao.Space := by
  have h3979 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h3979
private theorem fact1870 : ¬(TopologyByExample.TDSpace (sp33)) :=
  have _h3978 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h3980 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic13 _ _ _ fact1867 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1871 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1872 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1873 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1872 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1874 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic32 _ _ _ fact1871 fact1873 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1875 : ¬(T1Space (sp33)) :=
  have _h3987 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h3988 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic25 _ _ _ fact1874 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1876 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1877 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1878 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h3994 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic3 _ _ fact1877 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1879 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic24 _ _ _ fact1876 fact1878 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1880 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1879 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1881 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3998 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h3999 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic63 _ _ _ fact1880 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1882 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1871 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1883 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic24 _ _ _ fact1882 fact1873 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1884 : ¬(T2Space (sp33)) :=
  have _h4006 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4007 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic25 _ _ _ fact1883 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1885 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4011 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1865
  have _h4012 : Nonempty TopologyByExample.TwoLimitSequence := condition1866
  propLogic13 _ _ _ Shared02.fact122 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1886 : ¬(TopologyByExample.DSpace (sp33)) :=
  have _h4014 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4015 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic13 _ _ _ fact1885 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1887 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  have _h4018 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4019 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic64 _ _ _ _ _ fact1879 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1888 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1879 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1889 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  have _h4024 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4025 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic25 _ _ _ fact1888 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1890 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1891 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1890 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1892 : ¬(AlexandrovDiscrete (sp33)) :=
  have _h4030 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4031 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic25 _ _ _ fact1891 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1893 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4035 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1865
  have _h4036 : Nonempty TopologyByExample.TwoLimitSequence := condition1866
  propLogic64 _ _ _ _ _ Shared03.fact719 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1894 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  have _h4038 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4039 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic31 _ _ _ _ _ fact1893 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1895 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4043 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1865
  have _h4044 : Nonempty TopologyByExample.TwoLimitSequence := condition1866
  propLogic13 _ _ _ Shared02.fact106 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1896 : ¬(TopologyByExample.BSpace (sp33)) :=
  have _h4046 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4047 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic13 _ _ _ fact1895 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1897 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4051 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1865
  have _h4052 : Nonempty TopologyByExample.TwoLimitSequence := condition1866
  propLogic25 _ _ _ Shared03.fact704 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1898 : ¬(TopologyByExample.CSpace (sp33)) :=
  have _h4054 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4055 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic13 _ _ _ fact1897 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1899 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared02.fact118 Shared03.fact669 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1900 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic5 _ _ fact1876 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1901 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic9 _ _ _ fact1899 fact1900 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1902 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1872 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1903 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1902 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1904 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1903 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1905 : ¬(CompactSpace (sp33)) :=
  have _h4070 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4071 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic25 _ _ _ fact1904 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1906 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared02.fact117 Shared03.fact668 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1907 : LocallyCompactSpace (sp33) :=
  propLogic9 _ _ _ fact1906 fact1876 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1908 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4079 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1865
  have _h4080 : Nonempty TopologyByExample.TwoLimitSequence := condition1866
  propLogic13 _ _ _ Shared02.fact105 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1909 : ¬(PrespectralSpace (sp33)) :=
  have _h4082 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4083 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic13 _ _ _ fact1908 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1910 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4087 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1865
  have _h4088 : Nonempty TopologyByExample.TwoLimitSequence := condition1866
  propLogic29 _ _ _ _ _ Shared03.fact662 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1911 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  have _h4090 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4091 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic57 _ _ _ _ _ fact1910 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1912 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1904 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1913 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  have _h4096 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4097 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic25 _ _ _ fact1912 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1914 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1915 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1914 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1916 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic32 _ _ _ fact1915 fact1890 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1917 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h4104 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4105 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic25 _ _ _ fact1916 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1918 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1891 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Gao.Space)))
private theorem fact1919 : ¬(Finite (sp33)) :=
  have _h4110 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4111 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic25 _ _ _ fact1918 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1920 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared02.fact120 Shared03.fact673 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1921 : Countable (sp33) :=
  propLogic9 _ _ _ fact1920 fact1871 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1922 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared02.fact129 Shared03.fact715 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1923 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1924 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic5 _ _ fact1923 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1925 : FirstCountableTopology (sp33) :=
  propLogic9 _ _ _ fact1922 fact1924 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1926 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared02.fact128 Shared03.fact671 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1927 : SecondCountableTopology (sp33) :=
  propLogic9 _ _ _ fact1926 fact1923 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1928 : ¬(BaireSpace (sp33)) :=
  have _h4128 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1868
  have _h4129 : Nonempty TopologyByExample.Gao.Space := condition1869
  propLogic65 _ _ _ _ _ _ _ fact1878 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1929 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared02.fact124 Shared03.fact690 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1930 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1931 : T0Space (sp33) :=
  propLogic9 _ _ _ fact1929 fact1930 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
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
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact125, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact149, realises81⟩
-- 00001100000000000001000: sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact173, realises136⟩
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact1151, fact174, fact175, fact176, Shared03.fact1133, Shared03.fact1156, Shared03.fact1149, Shared03.fact1104, Shared03.fact1145, Shared03.fact1108, Shared03.fact1120, Shared03.fact1129, Shared03.fact1122, Shared03.fact1140, Shared03.fact1124, Shared03.fact1121, Shared03.fact1142, fact177, Shared03.fact1135, Shared03.fact1131, Shared03.fact1139, Shared03.fact1147, Shared03.fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true Shared03.fact1151) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_true Shared03.fact1133) (dec_true Shared03.fact1156) (dec_false Shared03.fact1149) (dec_false Shared03.fact1104) (dec_false Shared03.fact1145) (dec_false Shared03.fact1108) (dec_false Shared03.fact1120) (dec_false Shared03.fact1129) (dec_false Shared03.fact1122) (dec_false Shared03.fact1140) (dec_false Shared03.fact1124) (dec_false Shared03.fact1121) (dec_false Shared03.fact1142) (dec_false fact177) (dec_false Shared03.fact1135) (dec_true Shared03.fact1131) (dec_false Shared03.fact1139) (dec_false Shared03.fact1147) (dec_false Shared03.fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact1153, realises137⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact201, realises138⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact202, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact202) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact229, realises149⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact253, realises172⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact267, fact275, fact283, fact287, fact290, fact293, fact294, fact295, fact296, fact298, fact299, fact301, fact305, fact307, fact312, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact267) (dec_false fact275) (dec_false fact283) (dec_false fact287) (dec_false fact290) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_false fact305) (dec_true fact307) (dec_false fact312) (dec_false fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact315, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact339, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact340, fact341, fact342, fact343, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact356, fact358, fact360, fact362, fact364, fact366, fact367, fact368, fact370, fact372, fact374, fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact356) (dec_false fact358) (dec_false fact360) (dec_false fact362) (dec_false fact364) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact370) (dec_true fact372) (dec_false fact374) (dec_false fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact377, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact401, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact425, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact426, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_true fact447) (dec_false fact448) (dec_false fact449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact450, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact451, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact451) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact475, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact476, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact476) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact501, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact502, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact502) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact523) (dec_false fact524) (dec_false fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact526, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact527, fact528, fact529, fact530, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact548, fact550, fact552, fact563, fact565, fact567, fact568, fact569, fact571, fact574, fact578, fact579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact548) (dec_true fact550) (dec_true fact552) (dec_false fact563) (dec_false fact565) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact571) (dec_true fact574) (dec_false fact578) (dec_false fact579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact582, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact596, fact598, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact610, fact611, fact613, fact614, fact615, fact616, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact596) (dec_false fact598) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_true fact604) (dec_true fact605) (dec_false fact606) (dec_false fact607) (dec_false fact610) (dec_false fact611) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_false fact616) (dec_false fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact618, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true fact619) (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_true fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_true fact630) (dec_true fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact642, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact667, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact691, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact715, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_false fact737) (dec_false fact738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact739, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact740) (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact763, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact764, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact764) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact788, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact789, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact789) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_true fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact813, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact814, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact814) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact838, realises275⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850) (dec_true fact851) (dec_true fact852) (dec_false fact853) (dec_true fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_true fact860) (dec_false fact861) (dec_false fact862)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact863, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact864) (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_true fact876) (dec_true fact877) (dec_false fact878) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact887, realises291⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact891, fact894, fact895, fact896, fact898, fact901, fact903, fact906, fact908, fact911, fact912, fact915, fact919, fact920, fact926, fact927, fact929, fact930, fact933, fact936, fact937, fact938, fact942⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact891) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact898) (dec_true fact901) (dec_true fact903) (dec_false fact906) (dec_false fact908) (dec_false fact911) (dec_false fact912) (dec_true fact915) (dec_false fact919) (dec_true fact920) (dec_false fact926) (dec_false fact927) (dec_false fact929) (dec_false fact930) (dec_false fact933) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact942)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact944, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_true fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_true fact958) (dec_false fact959) (dec_true fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact969, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact890, fact889, fact899, fact888, fact897, fact900, fact902, fact905, fact907, fact910, fact909, fact914, fact918, fact913, fact925, fact960, fact928, fact924, fact932, fact935, fact904, fact931, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact890) (dec_true fact889) (dec_true fact899) (dec_true fact888) (dec_true fact897) (dec_true fact900) (dec_true fact902) (dec_false fact905) (dec_false fact907) (dec_false fact910) (dec_false fact909) (dec_true fact914) (dec_false fact918) (dec_true fact913) (dec_false fact925) (dec_true fact960) (dec_false fact928) (dec_false fact924) (dec_false fact932) (dec_false fact935) (dec_false fact904) (dec_false fact931) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact943, realises616⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact993, realises677⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact994, fact995, fact997, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact996, fact1013, fact1020, fact1021, fact1022, fact1018, fact1023, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact994) (dec_false fact995) (dec_false fact997) (dec_false fact1001) (dec_true fact1002) (dec_true fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact996) (dec_false fact1013) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1018) (dec_false fact1023) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1025, realises688⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_true fact1048)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1049, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1073⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_true fact1073)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1074, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095) (dec_false fact1096) (dec_true fact1097)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1098, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119) (dec_false fact1120) (dec_true fact1121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1122, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1123, fact1124, fact1125, fact1126, fact1127, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_true fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_true fact1146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1147, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_true fact1153) (dec_true fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_false fact1169) (dec_true fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1171, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1172, fact1173, fact1174, fact1175, fact345, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact355, fact357, fact359, fact361, fact363, fact365, fact1182, fact1183, fact369, fact371, fact373, fact1184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact345) (dec_true fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact355) (dec_false fact357) (dec_false fact359) (dec_false fact361) (dec_false fact363) (dec_false fact365) (dec_false fact1182) (dec_false fact1183) (dec_false fact369) (dec_true fact371) (dec_false fact373) (dec_true fact1184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact376, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1185, fact1187, fact1189, fact1193, fact1186, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1188, fact1204, fact1208, fact1209, fact1210, fact1211, fact1206, fact1212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1185) (dec_false fact1187) (dec_false fact1189) (dec_false fact1193) (dec_false fact1186) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1188) (dec_false fact1204) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1206) (dec_true fact1212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1213, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1214, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1214) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_true fact1237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1238, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1239, fact1240, fact1242, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1241, fact1258, fact1262, fact1263, fact1264, fact1265, fact1260, fact1266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1239) (dec_false fact1240) (dec_false fact1242) (dec_false fact1246) (dec_true fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1241) (dec_false fact1258) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_false fact1260) (dec_true fact1266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1267, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1268, fact1286, fact1288, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1287, fact1303, fact1306, fact1307, fact1308, fact1309, fact1304, fact1310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1268) (dec_false fact1286) (dec_false fact1288) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1287) (dec_false fact1303) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_false fact1304) (dec_true fact1310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1311, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1312, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1312) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_true fact1333) (dec_false fact1334) (dec_true fact1335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1336, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_true fact1359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1360, realises754⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1361, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1361) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_false fact1384) (dec_true fact1385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1386, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1387, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1387) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_false fact1409) (dec_true fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1411, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_true fact1418) (dec_true fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_true fact1433) (dec_false fact1434) (dec_true fact1437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1438, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1439, fact1440, fact1441, fact1442, fact534, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact547, fact549, fact551, fact562, fact564, fact566, fact1449, fact1450, fact570, fact573, fact577, fact1451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact534) (dec_true fact1443) (dec_true fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact547) (dec_true fact549) (dec_true fact551) (dec_false fact562) (dec_false fact564) (dec_false fact566) (dec_false fact1449) (dec_false fact1450) (dec_false fact570) (dec_true fact573) (dec_false fact577) (dec_true fact1451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact581, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_false fact1473) (dec_true fact1474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1475, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1497) (dec_true fact1498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1499, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_true fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_false fact1521) (dec_true fact1522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1523, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_false fact1545) (dec_true fact1546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1547, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_true fact1553) (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_false fact1569) (dec_true fact1570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1571, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_false fact1593) (dec_true fact1594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1595, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact273, fact272, fact276, fact271, fact344, fact1128, fact288, fact266, fact274, fact282, fact286, fact289, fact292, fact285, fact281, fact658, fact297, fact280, fact300, fact304, fact306, fact311, fact1072⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact273) (dec_true fact272) (dec_true fact276) (dec_true fact271) (dec_true fact344) (dec_true fact1128) (dec_true fact288) (dec_false fact266) (dec_false fact274) (dec_false fact282) (dec_false fact286) (dec_false fact289) (dec_false fact292) (dec_false fact285) (dec_false fact281) (dec_true fact658) (dec_false fact297) (dec_false fact280) (dec_false fact300) (dec_false fact304) (dec_true fact306) (dec_false fact311) (dec_true fact1072)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact314, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1596, fact1598, fact1600, fact1604, fact1597, fact1599, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1619, fact1620, fact1621, fact1622, fact1617, fact1623⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1596) (dec_false fact1598) (dec_false fact1600) (dec_false fact1604) (dec_false fact1597) (dec_false fact1599) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_false fact1615) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact1622) (dec_false fact1617) (dec_true fact1623)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1624, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1625, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1625) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646) (dec_false fact1647) (dec_true fact1648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1649, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1650, fact1651, fact1653, fact1657, fact1658, fact1652, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1673, fact1674, fact1675, fact1676, fact1671, fact1677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1650) (dec_false fact1651) (dec_false fact1653) (dec_false fact1657) (dec_true fact1658) (dec_false fact1652) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_false fact1666) (dec_false fact1667) (dec_true fact1668) (dec_false fact1669) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_false fact1671) (dec_true fact1677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1678, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1679, fact1691, fact1693, fact1696, fact1697, fact1692, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1711, fact1712, fact1713, fact1714, fact1709, fact1715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1679) (dec_false fact1691) (dec_false fact1693) (dec_false fact1696) (dec_true fact1697) (dec_false fact1692) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_true fact1707) (dec_false fact1708) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true fact1714) (dec_false fact1709) (dec_true fact1715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1716, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1717, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1717) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_true fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738) (dec_false fact1739) (dec_true fact1740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1741, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_false fact1755) (dec_false fact1756) (dec_true fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_true fact1762) (dec_false fact1763) (dec_true fact1764)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1765, realises823⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1766, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1766) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_true fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_true fact1778) (dec_true fact1779) (dec_true fact1780) (dec_false fact1781) (dec_true fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_true fact1787) (dec_false fact1788) (dec_true fact1789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1790, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1791, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1791) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_true fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_true fact1803) (dec_true fact1804) (dec_true fact1805) (dec_false fact1806) (dec_true fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_true fact1812) (dec_false fact1813) (dec_true fact1814)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1815, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_true fact1820) (dec_true fact1821) (dec_true fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_true fact1827) (dec_true fact1828) (dec_true fact1829) (dec_false fact1830) (dec_true fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_false fact1835) (dec_true fact1836) (dec_false fact1837) (dec_true fact1838)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1839, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨fact583, fact532, fact553, fact531, fact533, fact1417, fact608, fact595, fact597, fact600, fact599, fact546, fact542, fact545, fact560, fact854, fact609, fact559, fact612, fact593, fact572, fact576, fact1436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true fact583) (dec_true fact532) (dec_true fact553) (dec_true fact531) (dec_true fact533) (dec_true fact1417) (dec_true fact608) (dec_false fact595) (dec_false fact597) (dec_false fact600) (dec_false fact599) (dec_true fact546) (dec_true fact542) (dec_true fact545) (dec_false fact560) (dec_true fact854) (dec_false fact609) (dec_false fact559) (dec_false fact612) (dec_false fact593) (dec_true fact572) (dec_false fact576) (dec_true fact1436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, fact580, realises843⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1840, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1840) (dec_false fact1842) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_true fact1852) (dec_false fact1853) (dec_false fact1854) (dec_false fact1855) (dec_true fact1856) (dec_false fact1857) (dec_false fact1858) (dec_false fact1859) (dec_false fact1860) (dec_true fact1861) (dec_true fact1862) (dec_true fact1863)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1864, realises958⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1870, fact1875, fact1881, fact1884, fact1886, fact1887, fact1889, fact1892, fact1894, fact1896, fact1898, fact1901, fact1905, fact1907, fact1909, fact1911, fact1913, fact1917, fact1919, fact1921, fact1925, fact1927, fact1928⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1870) (dec_false fact1875) (dec_false fact1881) (dec_false fact1884) (dec_false fact1886) (dec_false fact1887) (dec_false fact1889) (dec_false fact1892) (dec_false fact1894) (dec_false fact1896) (dec_false fact1898) (dec_true fact1901) (dec_false fact1905) (dec_true fact1907) (dec_false fact1909) (dec_false fact1911) (dec_false fact1913) (dec_false fact1917) (dec_false fact1919) (dec_true fact1921) (dec_true fact1925) (dec_true fact1927) (dec_false fact1928)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1931, realises1123⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
