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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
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
import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.IsolatedComposition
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp3 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := (TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp16 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp17 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp18 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp20 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp25 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp26 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp27 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp28 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp34 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp39 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp40 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp41 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp45 := (TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp46 := (TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp47 := (TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp48 := (TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp49 := (TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp50 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp51 := (TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp52 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp53 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp54 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp55 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp56 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp59 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp60 := TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (TopologyByExample.MetricFan)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp64 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp66 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic33 _ _ _ Shared00.fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1 : ¬(T1Space (sp18)) :=
  propLogic33 _ _ _ Shared00.fact835 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic33 _ _ _ Shared00.fact822 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact3 : ¬(T2Space (sp18)) :=
  propLogic33 _ _ _ Shared00.fact836 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic33 _ _ _ Shared00.fact817 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic33 _ _ _ Shared00.fact837 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic33 _ _ _ Shared00.fact830 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic37 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic37 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic37 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic37 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic37 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact12 : ¬(CompactSpace (sp18)) :=
  propLogic37 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic37 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp18)) :=
  propLogic37 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic33 _ _ _ Shared00.fact806 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic37 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic37 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact18 : ¬(Finite (sp18)) :=
  propLogic37 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact19 : ¬(Countable (sp18)) :=
  propLogic37 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp18)) :=
  propLogic37 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp18)) :=
  propLogic37 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact22 : ¬(BaireSpace (sp18)) :=
  propLogic33 _ _ _ Shared00.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact23 : T0Space (sp18) :=
  propLogic59 _ _ _ Shared02.fact231 Shared00.fact833 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp26) :=
  propLogic74 _ _ _ Shared02.fact238 Shared03.fact630 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact25 : ¬(T1Space (sp26)) :=
  propLogic75 _ _ _ Shared03.fact633 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact27 : ¬(T2Space (sp26)) :=
  propLogic75 _ _ _ Shared03.fact635 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp26) :=
  propLogic74 _ _ _ Shared02.fact251 Shared03.fact619 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact636 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic76 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact36 : ¬(CompactSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact612 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact42 : ¬(Finite (sp26)) :=
  propLogic76 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact43 : ¬(Countable (sp26)) :=
  propLogic76 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp26)) :=
  propLogic76 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp26)) :=
  propLogic76 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact46 : ¬(BaireSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact610 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact47 : T0Space (sp26) :=
  propLogic74 _ _ _ Shared02.fact231 Shared03.fact631 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp35) :=
  propLogic74 _ _ _ Shared02.fact238 Shared03.fact381 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact49 : T1Space (sp35) :=
  propLogic74 _ _ _ Shared02.fact224 Shared01.fact409 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic75 _ _ _ Shared01.fact401 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact51 : ¬(T2Space (sp35)) :=
  propLogic75 _ _ _ Shared01.fact410 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact52 : TopologyByExample.DSpace (sp35) :=
  propLogic74 _ _ _ Shared02.fact251 Shared03.fact359 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic75 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic75 _ _ _ Shared03.fact378 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic76 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact60 : ¬(CompactSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact61 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact62 : ¬(PrespectralSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact63 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic75 _ _ _ Shared03.fact353 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact66 : ¬(Finite (sp35)) :=
  propLogic76 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact67 : ¬(Countable (sp35)) :=
  propLogic76 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact68 : ¬(FirstCountableTopology (sp35)) :=
  propLogic76 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact69 : ¬(SecondCountableTopology (sp35)) :=
  propLogic76 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact70 : ¬(BaireSpace (sp35)) :=
  propLogic75 _ _ _ Shared03.fact348 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : T0Space (sp35) :=
  propLogic74 _ _ _ Shared02.fact231 Shared03.fact384 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic30 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition73 : Nonempty TopologyByExample.MisraE0 := by
  have h149 : Nonempty TopologyByExample.MisraE0 := inferInstance
  exact h149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition74 : Nonempty (sp18) := by
  have h150 : Nonempty TopologyByExample.MisraE0 := condition73
  let : Nonempty TopologyByExample.MisraE0 := h150
  have h148 : Nonempty (sp18) := inferInstance
  exact h148
private theorem fact75 : ¬(T1Space (sp9)) :=
  have _h151 : Nonempty (sp18) := condition74
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact76 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h154 : Nonempty (sp18) := condition74
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact77 : ¬(T2Space (sp9)) :=
  have _h157 : Nonempty (sp18) := condition74
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact78 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic30 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact79 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic30 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact80 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic30 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact81 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic30 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact82 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic30 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact83 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic30 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact84 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic30 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact85 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic30 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact86 : CompactSpace (sp9) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact87 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic30 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact88 : ¬(PrespectralSpace (sp9)) :=
  propLogic30 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact89 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic30 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact90 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic30 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h186 : Nonempty (sp18) := condition74
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact92 : ¬(Finite (sp9)) :=
  propLogic30 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact93 : ¬(Countable (sp9)) :=
  propLogic30 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact94 : ¬(FirstCountableTopology (sp9)) :=
  propLogic30 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact95 : ¬(SecondCountableTopology (sp9)) :=
  propLogic30 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact96 : ¬(BaireSpace (sp9)) :=
  propLogic30 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact97 : T0Space (sp9) :=
  propLogic31 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact98 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic47 _ _ _ Shared01.fact754 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact99 : ¬(T1Space (sp57)) :=
  propLogic47 _ _ _ Shared01.fact755 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact100 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic47 _ _ _ Shared01.fact750 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact101 : ¬(T2Space (sp57)) :=
  propLogic47 _ _ _ Shared01.fact756 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact102 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic47 _ _ _ Shared01.fact746 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact103 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic47 _ _ _ Shared01.fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact104 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic47 _ _ _ Shared01.fact753 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact105 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic44 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact106 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact107 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact108 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact109 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact110 : ¬(CompactSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact111 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact112 : ¬(PrespectralSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact113 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic60 _ _ _ Shared02.fact240 Shared01.fact742 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact114 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact115 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic44 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact116 : ¬(Finite (sp57)) :=
  propLogic44 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact117 : ¬(Countable (sp57)) :=
  propLogic44 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact118 : ¬(FirstCountableTopology (sp57)) :=
  propLogic44 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact119 : ¬(SecondCountableTopology (sp57)) :=
  propLogic44 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact120 : ¬(BaireSpace (sp57)) :=
  propLogic47 _ _ _ Shared01.fact740 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact121 : T0Space (sp57) :=
  propLogic60 _ _ _ Shared02.fact231 Shared01.fact734 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact122 : TopologyByExample.TDSpace (sp58) :=
  propLogic60 _ _ _ Shared02.fact238 Shared02.fact444 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact123 : ¬(T1Space (sp58)) :=
  propLogic47 _ _ _ Shared02.fact629 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic47 _ _ _ Shared02.fact778 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact125 : ¬(T2Space (sp58)) :=
  propLogic47 _ _ _ Shared02.fact792 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact126 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic47 _ _ _ Shared03.fact966 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic47 _ _ _ Shared03.fact980 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic47 _ _ _ Shared03.fact981 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact129 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic44 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact134 : ¬(CompactSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact135 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact136 : ¬(PrespectralSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact137 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic60 _ _ _ Shared02.fact240 Shared03.fact955 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic44 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact140 : ¬(Finite (sp58)) :=
  propLogic44 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact141 : ¬(Countable (sp58)) :=
  propLogic44 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact142 : ¬(FirstCountableTopology (sp58)) :=
  propLogic44 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact143 : ¬(SecondCountableTopology (sp58)) :=
  propLogic44 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact144 : ¬(BaireSpace (sp58)) :=
  propLogic47 _ _ _ Shared03.fact950 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact145 : T0Space (sp58) :=
  propLogic60 _ _ _ Shared02.fact231 Shared03.fact979 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact146 : TopologyByExample.TDSpace (sp40) :=
  propLogic60 _ _ _ Shared02.fact238 Shared03.fact330 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact147 : ¬(T1Space (sp40)) :=
  propLogic47 _ _ _ Shared03.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact148 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic47 _ _ _ Shared03.fact323 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact149 : ¬(T2Space (sp40)) :=
  propLogic47 _ _ _ Shared03.fact334 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact150 : TopologyByExample.DSpace (sp40) :=
  propLogic60 _ _ _ Shared02.fact251 Shared03.fact315 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact151 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic47 _ _ _ Shared03.fact335 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact152 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic47 _ _ _ Shared03.fact329 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact153 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic44 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact154 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic44 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact155 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic44 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact156 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic44 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact157 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic44 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact158 : ¬(CompactSpace (sp40)) :=
  propLogic44 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact159 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic44 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact160 : ¬(PrespectralSpace (sp40)) :=
  propLogic44 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact161 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic60 _ _ _ Shared02.fact240 Shared03.fact308 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact162 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic44 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic44 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact164 : ¬(Finite (sp40)) :=
  propLogic44 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact165 : ¬(Countable (sp40)) :=
  propLogic44 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact166 : ¬(FirstCountableTopology (sp40)) :=
  propLogic44 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact167 : ¬(SecondCountableTopology (sp40)) :=
  propLogic44 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact168 : ¬(BaireSpace (sp40)) :=
  propLogic47 _ _ _ Shared03.fact304 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact169 : T0Space (sp40) :=
  propLogic60 _ _ _ Shared02.fact231 Shared03.fact332 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact170 : TopologyByExample.TDSpace (sp65) :=
  propLogic59 _ _ _ Shared02.fact238 Shared03.fact325 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact171 : T1Space (sp65) :=
  propLogic59 _ _ _ Shared02.fact224 Shared03.fact292 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact172 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic33 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact173 : ¬(T2Space (sp65)) :=
  propLogic33 _ _ _ Shared03.fact634 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact174 : TopologyByExample.DSpace (sp65) :=
  propLogic59 _ _ _ Shared02.fact251 Shared03.fact293 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact175 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic33 _ _ _ Shared03.fact294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact176 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic33 _ _ _ Shared03.fact295 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact177 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic33 _ _ _ Shared03.fact290 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact178 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic33 _ _ _ Shared03.fact326 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact179 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic33 _ _ _ Shared03.fact297 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact180 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic33 _ _ _ Shared03.fact296 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact181 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic37 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact182 : ¬(CompactSpace (sp65)) :=
  propLogic37 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact183 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic37 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact184 : ¬(PrespectralSpace (sp65)) :=
  propLogic37 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact185 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic59 _ _ _ Shared02.fact240 Shared03.fact307 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact186 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic37 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact187 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic33 _ _ _ Shared03.fact638 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact188 : ¬(Finite (sp65)) :=
  propLogic33 _ _ _ Shared03.fact318 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact189 : ¬(Countable (sp65)) :=
  propLogic37 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact190 : ¬(FirstCountableTopology (sp65)) :=
  propLogic37 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact191 : ¬(SecondCountableTopology (sp65)) :=
  propLogic37 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact192 : ¬(BaireSpace (sp65)) :=
  propLogic33 _ _ _ Shared03.fact303 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact193 : T0Space (sp65) :=
  propLogic59 _ _ _ Shared02.fact231 Shared03.fact331 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact194 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic30 _ _ fact98 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition195 : Nonempty (sp57) := by
  have h396 : Nonempty TopologyByExample.MisraE0 := condition73
  let : Nonempty TopologyByExample.MisraE0 := h396
  have h395 : Nonempty (sp57) := inferInstance
  exact h395
private theorem fact196 : ¬(T1Space (sp32)) :=
  have _h397 : Nonempty (sp57) := condition195
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact197 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h400 : Nonempty (sp57) := condition195
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact198 : ¬(T2Space (sp32)) :=
  have _h403 : Nonempty (sp57) := condition195
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact199 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic30 _ _ fact102 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact200 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic30 _ _ fact103 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact201 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic30 _ _ fact104 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact202 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic30 _ _ fact105 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact203 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic30 _ _ fact106 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact204 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic30 _ _ fact107 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact205 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic30 _ _ fact108 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact206 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic30 _ _ fact109 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact207 : CompactSpace (sp32) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact208 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic30 _ _ fact111 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact209 : ¬(PrespectralSpace (sp32)) :=
  propLogic30 _ _ fact112 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact210 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic31 _ _ fact113 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic30 _ _ fact114 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact212 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h432 : Nonempty (sp57) := condition195
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact213 : ¬(Finite (sp32)) :=
  propLogic30 _ _ fact116 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact214 : ¬(Countable (sp32)) :=
  propLogic30 _ _ fact117 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact215 : ¬(FirstCountableTopology (sp32)) :=
  propLogic30 _ _ fact118 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact216 : ¬(SecondCountableTopology (sp32)) :=
  propLogic30 _ _ fact119 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact217 : ¬(BaireSpace (sp32)) :=
  propLogic30 _ _ fact120 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact218 : T0Space (sp32) :=
  propLogic31 _ _ fact121 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact219 : TopologyByExample.TDSpace (sp43) :=
  propLogic31 _ _ fact170 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition220 : Nonempty (sp65) := by
  have h450 : Nonempty TopologyByExample.MisraE0 := condition73
  let : Nonempty TopologyByExample.MisraE0 := h450
  have h449 : Nonempty (sp65) := inferInstance
  exact h449
private theorem fact221 : ¬(T1Space (sp43)) :=
  have _h451 : Nonempty (sp65) := condition220
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact222 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h454 : Nonempty (sp65) := condition220
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact223 : ¬(T2Space (sp43)) :=
  have _h457 : Nonempty (sp65) := condition220
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact224 : TopologyByExample.DSpace (sp43) :=
  propLogic31 _ _ fact174 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact225 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic30 _ _ fact175 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact226 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic30 _ _ fact176 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact227 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic30 _ _ fact177 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact228 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic30 _ _ fact178 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact229 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic30 _ _ fact179 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact230 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic30 _ _ fact180 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact231 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic30 _ _ fact181 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact232 : CompactSpace (sp43) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact233 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic30 _ _ fact183 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact234 : ¬(PrespectralSpace (sp43)) :=
  propLogic30 _ _ fact184 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact235 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic31 _ _ fact185 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact236 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic30 _ _ fact186 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h486 : Nonempty (sp65) := condition220
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact238 : ¬(Finite (sp43)) :=
  propLogic30 _ _ fact188 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact239 : ¬(Countable (sp43)) :=
  propLogic30 _ _ fact189 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact240 : ¬(FirstCountableTopology (sp43)) :=
  propLogic30 _ _ fact190 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact241 : ¬(SecondCountableTopology (sp43)) :=
  propLogic30 _ _ fact191 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact242 : ¬(BaireSpace (sp43)) :=
  propLogic30 _ _ fact192 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact243 : T0Space (sp43) :=
  propLogic31 _ _ fact193 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact244 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic33 _ _ _ Shared00.fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : ¬(T1Space (sp17)) :=
  propLogic33 _ _ _ Shared00.fact835 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic33 _ _ _ Shared00.fact822 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact247 : ¬(T2Space (sp17)) :=
  propLogic33 _ _ _ Shared00.fact836 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic33 _ _ _ Shared00.fact817 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic33 _ _ _ Shared00.fact837 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic33 _ _ _ Shared00.fact830 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact251 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic37 _ _ _ Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact252 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic37 _ _ _ Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact253 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic37 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact254 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic37 _ _ _ Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact255 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic59 _ _ _ Shared03.fact173 Shared00.fact814 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : ¬(CompactSpace (sp17)) :=
  propLogic37 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact257 : LocallyCompactSpace (sp17) :=
  propLogic59 _ _ _ Shared03.fact172 Shared00.fact823 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(PrespectralSpace (sp17)) :=
  propLogic37 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact259 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic33 _ _ _ Shared00.fact806 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact260 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic37 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact261 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic37 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact262 : ¬(Finite (sp17)) :=
  propLogic37 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact263 : ¬(Countable (sp17)) :=
  propLogic37 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : FirstCountableTopology (sp17) :=
  propLogic59 _ _ _ Shared03.fact178 Shared00.fact821 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact265 : ¬(SecondCountableTopology (sp17)) :=
  propLogic37 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact266 : ¬(BaireSpace (sp17)) :=
  propLogic33 _ _ _ Shared00.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact267 : T0Space (sp17) :=
  propLogic59 _ _ _ Shared03.fact182 Shared00.fact833 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact268 : TopologyByExample.TDSpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact166 Shared00.fact860 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact269 : ¬(T1Space (sp33)) :=
  propLogic33 _ _ _ Shared00.fact862 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact270 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic33 _ _ _ Shared00.fact856 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact271 : ¬(T2Space (sp33)) :=
  propLogic33 _ _ _ Shared00.fact863 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact272 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic33 _ _ _ Shared00.fact852 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact273 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic33 _ _ _ Shared00.fact864 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact274 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic33 _ _ _ Shared00.fact859 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic37 _ _ _ Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact276 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic37 _ _ _ Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic37 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact278 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic37 _ _ _ Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact173 Shared00.fact850 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact280 : ¬(CompactSpace (sp33)) :=
  propLogic37 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact281 : LocallyCompactSpace (sp33) :=
  propLogic59 _ _ _ Shared03.fact172 Shared00.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact282 : ¬(PrespectralSpace (sp33)) :=
  propLogic37 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic33 _ _ _ Shared00.fact844 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact284 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic37 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact285 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic37 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact286 : ¬(Finite (sp33)) :=
  propLogic37 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : ¬(Countable (sp33)) :=
  propLogic37 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact288 : FirstCountableTopology (sp33) :=
  propLogic59 _ _ _ Shared03.fact178 Shared00.fact855 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact289 : ¬(SecondCountableTopology (sp33)) :=
  propLogic37 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact290 : ¬(BaireSpace (sp33)) :=
  propLogic33 _ _ _ Shared00.fact841 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact291 : T0Space (sp33) :=
  propLogic59 _ _ _ Shared03.fact182 Shared00.fact861 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact292 : TopologyByExample.TDSpace (sp25) :=
  propLogic74 _ _ _ Shared03.fact166 Shared03.fact630 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact293 : ¬(T1Space (sp25)) :=
  propLogic75 _ _ _ Shared03.fact633 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact294 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact295 : ¬(T2Space (sp25)) :=
  propLogic75 _ _ _ Shared03.fact635 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact296 : TopologyByExample.DSpace TopologyByExample.LongRay :=
  propLogic1 _ _ Shared03.fact154 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact297 : TopologyByExample.DSpace (sp25) :=
  propLogic74 _ _ _ fact296 Shared03.fact619 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact298 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact636 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact299 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact300 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic76 _ _ _ Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact301 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic76 _ _ _ Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact302 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic76 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact303 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic76 _ _ _ Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact304 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic74 _ _ _ Shared03.fact173 Shared03.fact616 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact305 : ¬(CompactSpace (sp25)) :=
  propLogic76 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact306 : LocallyCompactSpace (sp25) :=
  propLogic74 _ _ _ Shared03.fact172 Shared03.fact624 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact307 : ¬(PrespectralSpace (sp25)) :=
  propLogic76 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact308 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact612 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact309 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic76 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact310 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic76 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact311 : ¬(Finite (sp25)) :=
  propLogic76 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact312 : ¬(Countable (sp25)) :=
  propLogic76 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact313 : FirstCountableTopology (sp25) :=
  propLogic74 _ _ _ Shared03.fact178 Shared03.fact621 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact314 : ¬(SecondCountableTopology (sp25)) :=
  propLogic76 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact315 : ¬(BaireSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact610 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact316 : T0Space (sp25) :=
  propLogic74 _ _ _ Shared03.fact182 Shared03.fact631 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact317 : TopologyByExample.TDSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact166 Shared03.fact381 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact318 : T1Space (sp34) :=
  propLogic74 _ _ _ Shared03.fact154 Shared01.fact409 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact319 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic75 _ _ _ Shared01.fact401 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact320 : ¬(T2Space (sp34)) :=
  propLogic75 _ _ _ Shared01.fact410 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact321 : TopologyByExample.DSpace (sp34) :=
  propLogic74 _ _ _ fact296 Shared03.fact359 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact322 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic75 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact323 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic75 _ _ _ Shared03.fact378 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact324 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic76 _ _ _ Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact325 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact326 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact327 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact328 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact173 Shared01.fact395 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact329 : ¬(CompactSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact330 : LocallyCompactSpace (sp34) :=
  propLogic74 _ _ _ Shared03.fact172 Shared01.fact402 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact331 : ¬(PrespectralSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact332 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic75 _ _ _ Shared03.fact353 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact333 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact334 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact335 : ¬(Finite (sp34)) :=
  propLogic76 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact336 : ¬(Countable (sp34)) :=
  propLogic76 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact337 : FirstCountableTopology (sp34) :=
  propLogic74 _ _ _ Shared03.fact178 Shared03.fact366 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact338 : ¬(SecondCountableTopology (sp34)) :=
  propLogic76 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact339 : ¬(BaireSpace (sp34)) :=
  propLogic75 _ _ _ Shared03.fact348 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact340 : T0Space (sp34) :=
  propLogic74 _ _ _ Shared03.fact182 Shared03.fact384 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact341 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic30 _ _ fact244 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition342 : Nonempty TopologyByExample.LongRay := by
  have h698 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition343 : Nonempty (sp17) := by
  have h699 : Nonempty TopologyByExample.LongRay := condition342
  let : Nonempty TopologyByExample.LongRay := h699
  have h697 : Nonempty (sp17) := inferInstance
  exact h697
private theorem fact344 : ¬(T1Space (sp8)) :=
  have _h700 : Nonempty (sp17) := condition343
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact345 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h703 : Nonempty (sp17) := condition343
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact346 : ¬(T2Space (sp8)) :=
  have _h706 : Nonempty (sp17) := condition343
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact347 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic30 _ _ fact248 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact348 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic30 _ _ fact249 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact349 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic30 _ _ fact250 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact350 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic30 _ _ fact251 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact351 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic30 _ _ fact252 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact352 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic30 _ _ fact253 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact353 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic30 _ _ fact254 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact354 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic31 _ _ fact255 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact355 : CompactSpace (sp8) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact356 : LocallyCompactSpace (sp8) :=
  propLogic31 _ _ fact257 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact357 : ¬(PrespectralSpace (sp8)) :=
  propLogic30 _ _ fact258 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact358 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic30 _ _ fact259 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact359 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic30 _ _ fact260 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h735 : Nonempty (sp17) := condition343
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact361 : ¬(Finite (sp8)) :=
  propLogic30 _ _ fact262 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact362 : ¬(Countable (sp8)) :=
  propLogic30 _ _ fact263 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact363 : FirstCountableTopology (sp8) :=
  propLogic31 _ _ fact264 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact364 : ¬(SecondCountableTopology (sp8)) :=
  propLogic30 _ _ fact265 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact365 : ¬(BaireSpace (sp8)) :=
  propLogic30 _ _ fact266 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact366 : T0Space (sp8) :=
  propLogic31 _ _ fact267 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact367 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic47 _ _ _ Shared01.fact754 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact368 : ¬(T1Space (sp56)) :=
  propLogic47 _ _ _ Shared01.fact755 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact369 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic47 _ _ _ Shared01.fact750 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact370 : ¬(T2Space (sp56)) :=
  propLogic47 _ _ _ Shared01.fact756 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact371 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic47 _ _ _ Shared01.fact746 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact372 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic47 _ _ _ Shared01.fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact373 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic47 _ _ _ Shared01.fact753 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact374 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic44 _ _ _ Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact375 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact376 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact377 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact378 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact173 Shared01.fact745 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact379 : ¬(CompactSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact380 : LocallyCompactSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact172 Shared01.fact744 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact381 : ¬(PrespectralSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact382 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact168 Shared01.fact742 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact383 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact384 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact385 : ¬(Finite (sp56)) :=
  propLogic44 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact386 : ¬(Countable (sp56)) :=
  propLogic44 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact387 : FirstCountableTopology (sp56) :=
  propLogic60 _ _ _ Shared03.fact178 Shared01.fact748 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact388 : ¬(SecondCountableTopology (sp56)) :=
  propLogic44 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact389 : ¬(BaireSpace (sp56)) :=
  propLogic47 _ _ _ Shared01.fact740 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact390 : T0Space (sp56) :=
  propLogic60 _ _ _ Shared03.fact182 Shared01.fact734 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact391 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic75 _ _ _ Shared02.fact575 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact392 : ¬(T1Space (sp37)) :=
  propLogic75 _ _ _ Shared02.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic75 _ _ _ Shared02.fact568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact394 : ¬(T2Space (sp37)) :=
  propLogic75 _ _ _ Shared02.fact580 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact395 : TopologyByExample.DSpace (sp37) :=
  propLogic74 _ _ _ fact296 Shared02.fact559 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact396 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic75 _ _ _ Shared02.fact581 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact397 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic75 _ _ _ Shared02.fact574 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact398 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic76 _ _ _ Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact399 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic76 _ _ _ Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic76 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact401 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic76 _ _ _ Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact402 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic74 _ _ _ Shared03.fact173 Shared02.fact557 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact403 : ¬(CompactSpace (sp37)) :=
  propLogic76 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact404 : LocallyCompactSpace (sp37) :=
  propLogic74 _ _ _ Shared03.fact172 Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : ¬(PrespectralSpace (sp37)) :=
  propLogic76 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact406 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic74 _ _ _ Shared03.fact168 Shared02.fact550 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic76 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic76 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact409 : ¬(Finite (sp37)) :=
  propLogic76 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact410 : ¬(Countable (sp37)) :=
  propLogic76 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact411 : FirstCountableTopology (sp37) :=
  propLogic74 _ _ _ Shared03.fact178 Shared02.fact566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact412 : ¬(SecondCountableTopology (sp37)) :=
  propLogic76 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : ¬(BaireSpace (sp37)) :=
  propLogic75 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : T0Space (sp37) :=
  propLogic74 _ _ _ Shared03.fact182 Shared02.fact577 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : TopologyByExample.TDSpace (sp39) :=
  propLogic60 _ _ _ Shared03.fact166 Shared03.fact330 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact416 : ¬(T1Space (sp39)) :=
  propLogic47 _ _ _ Shared03.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact417 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact323 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact418 : ¬(T2Space (sp39)) :=
  propLogic47 _ _ _ Shared03.fact334 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact419 : TopologyByExample.DSpace (sp39) :=
  propLogic60 _ _ _ fact296 Shared03.fact315 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact420 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact335 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact421 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact329 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact422 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic44 _ _ _ Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact423 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact424 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact425 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact426 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic60 _ _ _ Shared03.fact173 Shared03.fact313 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact427 : ¬(CompactSpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact428 : LocallyCompactSpace (sp39) :=
  propLogic60 _ _ _ Shared03.fact172 Shared03.fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact429 : ¬(PrespectralSpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact430 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic60 _ _ _ Shared03.fact168 Shared03.fact308 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact431 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact432 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact433 : ¬(Finite (sp39)) :=
  propLogic44 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact434 : ¬(Countable (sp39)) :=
  propLogic44 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact435 : FirstCountableTopology (sp39) :=
  propLogic60 _ _ _ Shared03.fact178 Shared03.fact322 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact436 : ¬(SecondCountableTopology (sp39)) :=
  propLogic44 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact437 : ¬(BaireSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact304 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact438 : T0Space (sp39) :=
  propLogic60 _ _ _ Shared03.fact182 Shared03.fact332 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact439 : TopologyByExample.TDSpace (sp64) :=
  propLogic59 _ _ _ Shared03.fact166 Shared03.fact325 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact440 : T1Space (sp64) :=
  propLogic59 _ _ _ Shared03.fact154 Shared03.fact292 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact441 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic33 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact442 : ¬(T2Space (sp64)) :=
  propLogic33 _ _ _ Shared03.fact634 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact443 : TopologyByExample.DSpace (sp64) :=
  propLogic59 _ _ _ fact296 Shared03.fact293 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact444 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic33 _ _ _ Shared03.fact294 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact445 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic33 _ _ _ Shared03.fact295 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact446 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic33 _ _ _ Shared03.fact290 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact447 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic33 _ _ _ Shared03.fact326 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact448 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic33 _ _ _ Shared03.fact297 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact449 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic33 _ _ _ Shared03.fact296 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact450 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic59 _ _ _ Shared03.fact173 Shared03.fact312 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact451 : ¬(CompactSpace (sp64)) :=
  propLogic37 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact452 : LocallyCompactSpace (sp64) :=
  propLogic59 _ _ _ Shared03.fact172 Shared03.fact311 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact453 : ¬(PrespectralSpace (sp64)) :=
  propLogic37 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact454 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic59 _ _ _ Shared03.fact168 Shared03.fact307 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact455 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic37 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact456 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic33 _ _ _ Shared03.fact638 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact457 : ¬(Finite (sp64)) :=
  propLogic33 _ _ _ Shared03.fact318 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact458 : ¬(Countable (sp64)) :=
  propLogic37 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact459 : FirstCountableTopology (sp64) :=
  propLogic59 _ _ _ Shared03.fact178 Shared03.fact321 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact460 : ¬(SecondCountableTopology (sp64)) :=
  propLogic37 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact461 : ¬(BaireSpace (sp64)) :=
  propLogic33 _ _ _ Shared03.fact303 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact462 : T0Space (sp64) :=
  propLogic59 _ _ _ Shared03.fact182 Shared03.fact331 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact463 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic30 _ _ fact367 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition464 : Nonempty (sp56) := by
  have h945 : Nonempty TopologyByExample.LongRay := condition342
  let : Nonempty TopologyByExample.LongRay := h945
  have h944 : Nonempty (sp56) := inferInstance
  exact h944
private theorem fact465 : ¬(T1Space (sp31)) :=
  have _h946 : Nonempty (sp56) := condition464
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact466 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h949 : Nonempty (sp56) := condition464
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact467 : ¬(T2Space (sp31)) :=
  have _h952 : Nonempty (sp56) := condition464
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact468 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic30 _ _ fact371 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact469 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic30 _ _ fact372 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact470 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic30 _ _ fact373 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact471 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic30 _ _ fact374 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact472 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic30 _ _ fact375 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact473 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic30 _ _ fact376 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact474 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic30 _ _ fact377 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact475 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic31 _ _ fact378 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact476 : CompactSpace (sp31) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact477 : LocallyCompactSpace (sp31) :=
  propLogic31 _ _ fact380 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact478 : ¬(PrespectralSpace (sp31)) :=
  propLogic30 _ _ fact381 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact479 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic31 _ _ fact382 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact480 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic30 _ _ fact383 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact481 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h981 : Nonempty (sp56) := condition464
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact482 : ¬(Finite (sp31)) :=
  propLogic30 _ _ fact385 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact483 : ¬(Countable (sp31)) :=
  propLogic30 _ _ fact386 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact484 : FirstCountableTopology (sp31) :=
  propLogic31 _ _ fact387 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact485 : ¬(SecondCountableTopology (sp31)) :=
  propLogic30 _ _ fact388 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact486 : ¬(BaireSpace (sp31)) :=
  propLogic30 _ _ fact389 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact487 : T0Space (sp31) :=
  propLogic31 _ _ fact390 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact488 : TopologyByExample.TDSpace (sp42) :=
  propLogic31 _ _ fact439 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition489 : Nonempty (sp64) := by
  have h999 : Nonempty TopologyByExample.LongRay := condition342
  let : Nonempty TopologyByExample.LongRay := h999
  have h998 : Nonempty (sp64) := inferInstance
  exact h998
private theorem fact490 : ¬(T1Space (sp42)) :=
  have _h1000 : Nonempty (sp64) := condition489
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact491 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1003 : Nonempty (sp64) := condition489
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact492 : ¬(T2Space (sp42)) :=
  have _h1006 : Nonempty (sp64) := condition489
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact493 : TopologyByExample.DSpace (sp42) :=
  propLogic31 _ _ fact443 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic30 _ _ fact444 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact495 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic30 _ _ fact445 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact496 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic30 _ _ fact446 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact497 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic30 _ _ fact447 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact498 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic30 _ _ fact448 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact499 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic30 _ _ fact449 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact500 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic31 _ _ fact450 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact501 : CompactSpace (sp42) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact502 : LocallyCompactSpace (sp42) :=
  propLogic31 _ _ fact452 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact503 : ¬(PrespectralSpace (sp42)) :=
  propLogic30 _ _ fact453 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact504 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic31 _ _ fact454 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact505 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic30 _ _ fact455 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact506 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1035 : Nonempty (sp64) := condition489
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact507 : ¬(Finite (sp42)) :=
  propLogic30 _ _ fact457 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact508 : ¬(Countable (sp42)) :=
  propLogic30 _ _ fact458 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact509 : FirstCountableTopology (sp42) :=
  propLogic31 _ _ fact459 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact510 : ¬(SecondCountableTopology (sp42)) :=
  propLogic30 _ _ fact460 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact511 : ¬(BaireSpace (sp42)) :=
  propLogic30 _ _ fact461 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact512 : T0Space (sp42) :=
  propLogic31 _ _ fact462 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact513 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic30 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact514 : ¬(T1Space (sp6)) :=
  have _h1052 : Nonempty (sp18) := condition74
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact515 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1055 : Nonempty (sp18) := condition74
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact516 : ¬(T2Space (sp6)) :=
  have _h1058 : Nonempty (sp18) := condition74
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact517 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic30 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact518 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic30 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact519 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic30 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact520 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic95 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact521 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic96 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact522 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic30 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact523 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic30 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact524 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic30 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact525 : ¬(CompactSpace (sp6)) :=
  propLogic30 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact526 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic30 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact527 : ¬(PrespectralSpace (sp6)) :=
  propLogic30 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact528 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic30 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact529 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic30 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact530 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1087 : Nonempty (sp18) := condition74
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact531 : ¬(Finite (sp6)) :=
  propLogic30 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact532 : ¬(Countable (sp6)) :=
  propLogic30 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact533 : ¬(FirstCountableTopology (sp6)) :=
  propLogic30 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact534 : ¬(SecondCountableTopology (sp6)) :=
  propLogic30 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact535 : BaireSpace (sp6) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact536 : T0Space (sp6) :=
  propLogic31 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact537 : TopologyByExample.TDSpace (sp15) :=
  propLogic74 _ _ _ Shared02.fact238 Shared00.fact500 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(T1Space (sp15)) :=
  propLogic75 _ _ _ Shared00.fact504 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic75 _ _ _ Shared00.fact485 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(T2Space (sp15)) :=
  propLogic75 _ _ _ Shared00.fact506 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic75 _ _ _ Shared00.fact477 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic75 _ _ _ Shared00.fact507 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic75 _ _ _ Shared00.fact497 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact544 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic76 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact545 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic76 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic76 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic76 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic76 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact549 : ¬(CompactSpace (sp15)) :=
  propLogic76 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact550 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic76 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact551 : ¬(PrespectralSpace (sp15)) :=
  propLogic76 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic75 _ _ _ Shared00.fact462 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact553 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic76 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic76 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact555 : ¬(Finite (sp15)) :=
  propLogic76 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact556 : ¬(Countable (sp15)) :=
  propLogic76 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact557 : ¬(FirstCountableTopology (sp15)) :=
  propLogic76 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact558 : ¬(SecondCountableTopology (sp15)) :=
  propLogic76 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact559 : BaireSpace (sp15) :=
  propLogic74 _ _ _ Shared02.fact237 Shared00.fact459 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact560 : T0Space (sp15) :=
  propLogic74 _ _ _ Shared02.fact231 Shared00.fact502 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact561 : TopologyByExample.TDSpace (sp27) :=
  propLogic74 _ _ _ Shared02.fact238 Shared03.fact668 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact562 : ¬(T1Space (sp27)) :=
  propLogic75 _ _ _ Shared03.fact671 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact563 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic75 _ _ _ Shared03.fact663 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact564 : ¬(T2Space (sp27)) :=
  propLogic75 _ _ _ Shared03.fact673 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact565 : TopologyByExample.DSpace (sp27) :=
  propLogic74 _ _ _ Shared02.fact251 Shared03.fact658 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact566 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic75 _ _ _ Shared03.fact674 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact567 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic75 _ _ _ Shared03.fact666 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact568 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic76 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact569 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic76 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact570 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic76 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact571 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic76 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact572 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic76 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact573 : ¬(CompactSpace (sp27)) :=
  propLogic76 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact574 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic76 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact575 : ¬(PrespectralSpace (sp27)) :=
  propLogic76 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact576 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic75 _ _ _ Shared03.fact643 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic76 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact578 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic76 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact579 : ¬(Finite (sp27)) :=
  propLogic76 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact580 : ¬(Countable (sp27)) :=
  propLogic76 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact581 : ¬(FirstCountableTopology (sp27)) :=
  propLogic76 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact582 : ¬(SecondCountableTopology (sp27)) :=
  propLogic76 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact583 : BaireSpace (sp27) :=
  propLogic74 _ _ _ Shared02.fact237 Shared03.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact584 : T0Space (sp27) :=
  propLogic74 _ _ _ Shared02.fact231 Shared03.fact670 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact585 : TopologyByExample.TDSpace (sp36) :=
  propLogic74 _ _ _ Shared02.fact238 Shared01.fact447 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact586 : T1Space (sp36) :=
  propLogic74 _ _ _ Shared02.fact224 Shared01.fact450 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact587 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic75 _ _ _ Shared01.fact437 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact588 : ¬(T2Space (sp36)) :=
  propLogic75 _ _ _ Shared01.fact451 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact589 : TopologyByExample.DSpace (sp36) :=
  propLogic74 _ _ _ Shared02.fact251 Shared01.fact433 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact590 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic75 _ _ _ Shared01.fact452 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact591 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic75 _ _ _ Shared01.fact445 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact592 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic76 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact593 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic76 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact594 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic76 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact595 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic76 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact596 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic76 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact597 : ¬(CompactSpace (sp36)) :=
  propLogic76 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact598 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic76 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact599 : ¬(PrespectralSpace (sp36)) :=
  propLogic76 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact600 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic75 _ _ _ Shared01.fact421 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact601 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic76 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact602 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic76 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact603 : ¬(Finite (sp36)) :=
  propLogic76 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact604 : ¬(Countable (sp36)) :=
  propLogic76 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact605 : ¬(FirstCountableTopology (sp36)) :=
  propLogic76 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact606 : ¬(SecondCountableTopology (sp36)) :=
  propLogic76 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact607 : BaireSpace (sp36) :=
  propLogic74 _ _ _ Shared02.fact237 Shared01.fact419 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact608 : T0Space (sp36) :=
  propLogic74 _ _ _ Shared02.fact231 Shared01.fact449 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact609 : TopologyByExample.TDSpace (sp48) :=
  propLogic28 _ _ _ Shared02.fact238 Shared03.fact601 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition610 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1249 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1249
private theorem fact611 : ¬(T1Space (sp48)) :=
  have _h1248 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1250 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic47 _ _ _ Shared03.fact632 («conditional_rule.product-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact612 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1253 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1254 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic48 _ _ _ Shared01.fact133 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact613 : ¬(T2Space (sp48)) :=
  have _h1257 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1258 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic47 _ _ _ Shared01.fact140 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact614 : TopologyByExample.DSpace (sp48) :=
  propLogic28 _ _ _ Shared02.fact251 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact615 : TopologyByExample.SoberSpace (sp48) :=
  propLogic28 _ _ _ Shared02.fact243 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact616 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic2 _ _ fact615 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact617 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h1267 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1268 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact228 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact618 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h1271 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1272 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic46 _ _ _ _ _ Shared02.fact257 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact619 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h1275 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1276 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact236 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact620 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h1279 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1280 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact239 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact621 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  have _h1283 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1284 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact247 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact622 : ¬(CompactSpace (sp48)) :=
  have _h1287 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1288 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact242 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact623 : ¬(LocallyCompactSpace (sp48)) :=
  have _h1291 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1292 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic45 _ _ _ Shared02.fact246 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact624 : ¬(PrespectralSpace (sp48)) :=
  have _h1295 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1296 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact235 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact625 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h1299 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1300 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic43 _ _ _ _ _ Shared03.fact580 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact626 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h1303 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1304 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact256 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact627 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1307 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1308 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact234 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact628 : ¬(Finite (sp48)) :=
  have _h1311 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1312 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact253 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact629 : ¬(Countable (sp48)) :=
  have _h1315 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1316 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared02.fact250 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact630 : ¬(FirstCountableTopology (sp48)) :=
  have _h1319 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic38 _ _ Shared02.fact255 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact631 : ¬(SecondCountableTopology (sp48)) :=
  have _h1322 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic38 _ _ Shared02.fact258 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact632 : BaireSpace (sp48) :=
  have _h1325 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1326 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic42 _ _ _ _ _ _ _ Shared02.fact237 Shared03.fact571 Shared03.fact575 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact633 : T0Space (sp48) :=
  propLogic28 _ _ _ Shared02.fact231 Shared03.fact600 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact634 : TopologyByExample.TDSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact238 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact635 : T1Space (sp51) :=
  propLogic29 _ _ _ Shared02.fact224 Shared03.fact337 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition636 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1336 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1336
private theorem fact637 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1335 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1337 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic39 _ _ _ Shared03.fact748 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact638 : ¬(T2Space (sp51)) :=
  have _h1340 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1341 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact755 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact639 : TopologyByExample.DSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact251 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact640 : TopologyByExample.SoberSpace (sp51) :=
  propLogic29 _ _ _ Shared02.fact243 Shared03.fact546 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact641 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic2 _ _ fact640 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact642 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1350 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1351 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact340 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact643 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1354 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1355 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic41 _ _ _ _ _ Shared03.fact373 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact644 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1358 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1359 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact345 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact645 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1362 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1363 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact344 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact646 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  have _h1366 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1367 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic37 _ _ _ Shared02.fact247 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact647 : ¬(CompactSpace (sp51)) :=
  have _h1370 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1371 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic37 _ _ _ Shared02.fact242 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact648 : ¬(LocallyCompactSpace (sp51)) :=
  have _h1374 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1375 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic99 _ _ _ Shared02.fact246 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact649 : ¬(PrespectralSpace (sp51)) :=
  have _h1378 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1379 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic37 _ _ _ Shared02.fact235 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact650 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1382 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1383 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic53 _ _ _ _ _ Shared03.fact352 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact651 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1386 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1387 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact370 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact652 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1390 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1391 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact338 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact653 : ¬(Finite (sp51)) :=
  have _h1394 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1395 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact361 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact654 : ¬(Countable (sp51)) :=
  have _h1398 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1399 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact355 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact655 : ¬(FirstCountableTopology (sp51)) :=
  have _h1402 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic38 _ _ Shared02.fact255 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact656 : ¬(SecondCountableTopology (sp51)) :=
  have _h1405 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic38 _ _ Shared02.fact258 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact657 : BaireSpace (sp51) :=
  have _h1408 : Nonempty TopologyByExample.MisraE0 := condition73
  have _h1409 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic54 _ _ _ _ _ _ _ Shared02.fact237 Shared03.fact545 Shared03.fact547 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact658 : T0Space (sp51) :=
  propLogic29 _ _ _ Shared02.fact231 Shared03.fact383 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact659 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic62 _ _ fact72 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact660 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic62 _ _ fact78 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact661 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact660 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact662 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic62 _ _ fact89 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact663 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact662 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact664 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic35 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact665 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h1428 : Nonempty (sp18) := condition74
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp18)))
private theorem fact666 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic38 _ _ fact665 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact667 : ¬(T2Space (sp2)) :=
  propLogic22 _ _ _ fact664 fact666 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact668 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic62 _ _ fact79 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact669 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic62 _ _ fact80 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact670 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic38 _ _ fact81 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact671 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic97 _ _ _ fact82 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact672 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic62 _ _ fact83 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact673 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic62 _ _ fact84 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact674 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic62 _ _ fact85 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact675 : CompactSpace (sp2) :=
  propLogic63 _ _ fact86 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact676 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic62 _ _ fact87 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact677 : ¬(PrespectralSpace (sp2)) :=
  propLogic62 _ _ fact88 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact678 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic62 _ _ fact90 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact679 : LocallyPathConnectedSpace (sp2) :=
  propLogic35 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp9)))
private theorem fact680 : LocallyConnectedSpace (sp2) :=
  propLogic1 _ _ fact679 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact681 : CountablyCompactSpace (sp9) :=
  propLogic35 _ («conditional_rule.open-extension-countably-compact» (X := (sp18)))
private theorem fact682 : CountablyCompactSpace (sp2) :=
  propLogic63 _ _ fact681 («conditional_rule.closed-extension-countably-compact» (X := (sp9)))
private theorem fact683 : ¬(FirstCountableTopology (sp2)) :=
  propLogic62 _ _ fact94 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact684 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic12 _ _ _ fact682 fact683 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic12 _ _ _ fact680 fact684 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact686 : ¬(Finite (sp2)) :=
  propLogic62 _ _ fact92 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact687 : ¬(Countable (sp2)) :=
  propLogic62 _ _ fact93 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact688 : ¬(SecondCountableTopology (sp2)) :=
  propLogic62 _ _ fact95 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact689 : BaireSpace (sp2) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact690 : T0Space (sp2) :=
  propLogic63 _ _ fact97 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact691 : TopologyByExample.TDSpace (sp22) :=
  propLogic31 _ _ fact634 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition692 : Nonempty (sp51) := by
  have h1482 : Nonempty TopologyByExample.MisraE0 := condition73
  let : Nonempty TopologyByExample.MisraE0 := h1482
  have h1483 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1483
  have h1481 : Nonempty (sp51) := inferInstance
  exact h1481
private theorem fact693 : ¬(T1Space (sp22)) :=
  have _h1484 : Nonempty (sp51) := condition692
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact694 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1487 : Nonempty (sp51) := condition692
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact695 : ¬(T2Space (sp22)) :=
  have _h1490 : Nonempty (sp51) := condition692
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact696 : TopologyByExample.DSpace (sp22) :=
  propLogic31 _ _ fact639 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact697 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic31 _ _ fact641 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact698 : TopologyByExample.SoberSpace (sp22) :=
  propLogic31 _ _ fact640 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact699 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic30 _ _ fact642 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact700 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic30 _ _ fact643 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact701 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic30 _ _ fact644 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact702 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic30 _ _ fact645 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact703 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic30 _ _ fact646 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact704 : CompactSpace (sp22) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact705 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic30 _ _ fact648 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact706 : ¬(PrespectralSpace (sp22)) :=
  propLogic30 _ _ fact649 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact707 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic30 _ _ fact650 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact708 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic30 _ _ fact651 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact709 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1519 : Nonempty (sp51) := condition692
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact710 : ¬(Finite (sp22)) :=
  propLogic30 _ _ fact653 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact711 : ¬(Countable (sp22)) :=
  propLogic30 _ _ fact654 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact712 : ¬(FirstCountableTopology (sp22)) :=
  propLogic30 _ _ fact655 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact713 : ¬(SecondCountableTopology (sp22)) :=
  propLogic30 _ _ fact656 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact714 : BaireSpace (sp22) :=
  propLogic31 _ _ fact657 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact715 : T0Space (sp22) :=
  propLogic31 _ _ fact658 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact716 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic30 _ _ fact98 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact717 : ¬(T1Space (sp30)) :=
  have _h1536 : Nonempty (sp57) := condition195
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1539 : Nonempty (sp57) := condition195
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact719 : ¬(T2Space (sp30)) :=
  have _h1542 : Nonempty (sp57) := condition195
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact720 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic30 _ _ fact102 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact721 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic30 _ _ fact103 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact722 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic30 _ _ fact104 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact723 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic95 _ _ fact105 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact724 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic96 _ _ _ fact106 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact725 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic30 _ _ fact107 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact726 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic30 _ _ fact108 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact727 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic30 _ _ fact109 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact728 : ¬(CompactSpace (sp30)) :=
  propLogic30 _ _ fact110 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact729 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic30 _ _ fact111 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact730 : ¬(PrespectralSpace (sp30)) :=
  propLogic30 _ _ fact112 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact731 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic31 _ _ fact113 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact732 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic30 _ _ fact114 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact733 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1571 : Nonempty (sp57) := condition195
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact734 : ¬(Finite (sp30)) :=
  propLogic30 _ _ fact116 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact735 : ¬(Countable (sp30)) :=
  propLogic30 _ _ fact117 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact736 : ¬(FirstCountableTopology (sp30)) :=
  propLogic30 _ _ fact118 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact737 : ¬(SecondCountableTopology (sp30)) :=
  propLogic30 _ _ fact119 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact738 : BaireSpace (sp30) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact739 : T0Space (sp30) :=
  propLogic31 _ _ fact121 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact740 : TopologyByExample.TDSpace (sp45) :=
  propLogic59 _ _ _ Shared02.fact238 Shared03.fact85 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact741 : ¬(T1Space (sp45)) :=
  propLogic33 _ _ _ Shared03.fact86 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact742 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact83 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact743 : ¬(T2Space (sp45)) :=
  propLogic33 _ _ _ Shared03.fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact744 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact77 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact745 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact82 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact746 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact84 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact747 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic37 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact748 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact78 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact749 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact750 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact751 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact752 : ¬(CompactSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact753 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact754 : ¬(PrespectralSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact755 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic59 _ _ _ Shared02.fact240 Shared03.fact64 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact756 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic37 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact757 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic33 _ _ _ Shared03.fact88 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact758 : ¬(Finite (sp45)) :=
  propLogic33 _ _ _ Shared03.fact79 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact759 : ¬(Countable (sp45)) :=
  propLogic33 _ _ _ Shared03.fact76 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact760 : ¬(FirstCountableTopology (sp45)) :=
  propLogic37 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact761 : ¬(SecondCountableTopology (sp45)) :=
  propLogic33 _ _ _ Shared03.fact71 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact762 : BaireSpace (sp45) :=
  propLogic59 _ _ _ Shared02.fact237 Shared03.fact61 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact763 : T0Space (sp45) :=
  propLogic59 _ _ _ Shared02.fact231 Shared03.fact81 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact764 : TopologyByExample.TDSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact238 Shared00.fact338 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact765 : ¬(T1Space (sp41)) :=
  propLogic47 _ _ _ Shared00.fact340 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact766 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic47 _ _ _ Shared00.fact333 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact767 : ¬(T2Space (sp41)) :=
  propLogic47 _ _ _ Shared00.fact341 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact768 : TopologyByExample.DSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact251 Shared00.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact769 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic47 _ _ _ Shared00.fact342 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact770 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic47 _ _ _ Shared00.fact337 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact771 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic44 _ _ _ Shared02.fact228 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact772 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact773 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact774 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact239 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact775 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact776 : ¬(CompactSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact777 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact778 : ¬(PrespectralSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact779 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact240 Shared00.fact325 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact780 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact781 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact782 : ¬(Finite (sp41)) :=
  propLogic44 _ _ _ Shared02.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact783 : ¬(Countable (sp41)) :=
  propLogic44 _ _ _ Shared02.fact250 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact784 : ¬(FirstCountableTopology (sp41)) :=
  propLogic44 _ _ _ Shared02.fact255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact785 : ¬(SecondCountableTopology (sp41)) :=
  propLogic44 _ _ _ Shared02.fact258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact786 : BaireSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact237 Shared00.fact323 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact787 : T0Space (sp41) :=
  propLogic60 _ _ _ Shared02.fact231 Shared00.fact339 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact788 : TopologyByExample.TDSpace (sp66) :=
  propLogic59 _ _ _ Shared02.fact238 Shared03.fact667 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact789 : T1Space (sp66) :=
  propLogic59 _ _ _ Shared02.fact224 Shared03.fact652 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact790 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact662 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact791 : ¬(T2Space (sp66)) :=
  propLogic33 _ _ _ Shared03.fact672 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact792 : TopologyByExample.DSpace (sp66) :=
  propLogic59 _ _ _ Shared02.fact251 Shared03.fact657 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact793 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact661 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact794 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact665 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact795 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic33 _ _ _ Shared03.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact796 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact708 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact797 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact798 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact681 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact799 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic37 _ _ _ Shared02.fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact800 : ¬(CompactSpace (sp66)) :=
  propLogic37 _ _ _ Shared02.fact242 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact801 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic37 _ _ _ Shared02.fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact802 : ¬(PrespectralSpace (sp66)) :=
  propLogic37 _ _ _ Shared02.fact235 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact803 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic59 _ _ _ Shared02.fact240 Shared00.fact95 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact804 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic37 _ _ _ Shared02.fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact805 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic33 _ _ _ Shared03.fact676 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact806 : ¬(Finite (sp66)) :=
  propLogic33 _ _ _ Shared03.fact703 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact807 : ¬(Countable (sp66)) :=
  propLogic33 _ _ _ Shared03.fact655 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact808 : ¬(FirstCountableTopology (sp66)) :=
  propLogic33 _ _ _ Shared03.fact659 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact809 : ¬(SecondCountableTopology (sp66)) :=
  propLogic33 _ _ _ Shared03.fact702 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact810 : BaireSpace (sp66) :=
  propLogic59 _ _ _ Shared02.fact237 Shared03.fact640 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact811 : T0Space (sp66) :=
  propLogic59 _ _ _ Shared02.fact231 Shared03.fact669 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact812 : TopologyByExample.TDSpace (sp60) :=
  propLogic63 _ _ Shared02.fact238 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact813 : ¬(T1Space (sp60)) :=
  have _h1732 : Nonempty TopologyByExample.MisraE0 := condition73
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact814 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1735 : Nonempty TopologyByExample.MisraE0 := condition73
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact815 : ¬(T2Space (sp60)) :=
  have _h1738 : Nonempty TopologyByExample.MisraE0 := condition73
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact816 : TopologyByExample.DSpace (sp60) :=
  propLogic63 _ _ Shared02.fact251 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact817 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic63 _ _ Shared02.fact259 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact818 : TopologyByExample.SoberSpace (sp60) :=
  propLogic63 _ _ Shared02.fact243 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact819 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic38 _ _ Shared02.fact228 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.MisraE0)))
private theorem fact820 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic97 _ _ _ Shared02.fact257 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact821 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic62 _ _ Shared02.fact236 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact822 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic62 _ _ Shared02.fact239 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact823 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic62 _ _ Shared02.fact247 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact824 : ¬(CompactSpace (sp60)) :=
  propLogic62 _ _ Shared02.fact242 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact825 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic62 _ _ Shared02.fact246 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact826 : ¬(PrespectralSpace (sp60)) :=
  propLogic62 _ _ Shared02.fact235 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact827 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic63 _ _ Shared02.fact240 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact828 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic62 _ _ Shared02.fact256 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact829 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1767 : Nonempty TopologyByExample.MisraE0 := condition73
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact830 : ¬(Finite (sp60)) :=
  propLogic62 _ _ Shared02.fact253 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact831 : ¬(Countable (sp60)) :=
  propLogic62 _ _ Shared02.fact250 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact832 : ¬(FirstCountableTopology (sp60)) :=
  propLogic62 _ _ Shared02.fact255 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact833 : ¬(SecondCountableTopology (sp60)) :=
  propLogic62 _ _ Shared02.fact258 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact834 : BaireSpace (sp60) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact835 : T0Space (sp60) :=
  propLogic63 _ _ Shared02.fact231 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact836 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic62 _ _ fact194 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact837 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic62 _ _ fact199 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact838 : ¬(T1Space (sp11)) :=
  propLogic3 _ _ fact837 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp11)))
private theorem fact839 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic62 _ _ fact200 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact840 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic0 _ _ fact839 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact841 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic35 _ («conditional_rule.closed-extension-path-connected» (X := (sp32)))
private theorem fact842 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp32)) :=
  have _h1796 : Nonempty (sp57) := condition195
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact843 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic38 _ _ fact842 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp32)))
private theorem fact844 : ¬(T2Space (sp11)) :=
  propLogic22 _ _ _ fact841 fact843 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact845 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic62 _ _ fact201 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact846 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic38 _ _ fact202 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact847 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic97 _ _ _ fact203 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact848 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic62 _ _ fact204 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact849 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic62 _ _ fact205 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact850 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic62 _ _ fact206 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact851 : CompactSpace (sp11) :=
  propLogic63 _ _ fact207 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact852 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic62 _ _ fact208 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact853 : ¬(PrespectralSpace (sp11)) :=
  propLogic62 _ _ fact209 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact854 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic63 _ _ fact210 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact855 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic62 _ _ fact211 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact856 : LocallyPathConnectedSpace (sp11) :=
  propLogic35 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp32)))
private theorem fact857 : LocallyConnectedSpace (sp11) :=
  propLogic1 _ _ fact856 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact858 : CountablyCompactSpace (sp32) :=
  propLogic35 _ («conditional_rule.open-extension-countably-compact» (X := (sp57)))
private theorem fact859 : CountablyCompactSpace (sp11) :=
  propLogic63 _ _ fact858 («conditional_rule.closed-extension-countably-compact» (X := (sp32)))
private theorem fact860 : ¬(FirstCountableTopology (sp11)) :=
  propLogic62 _ _ fact215 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact861 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic12 _ _ _ fact859 fact860 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact862 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic12 _ _ _ fact857 fact861 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact863 : ¬(Finite (sp11)) :=
  propLogic62 _ _ fact213 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact864 : ¬(Countable (sp11)) :=
  propLogic62 _ _ fact214 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact865 : ¬(SecondCountableTopology (sp11)) :=
  propLogic62 _ _ fact216 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact866 : BaireSpace (sp11) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact867 : T0Space (sp11) :=
  propLogic63 _ _ fact218 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact868 : TopologyByExample.TDSpace (sp44) :=
  propLogic31 _ _ fact788 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition869 : Nonempty (sp66) := by
  have h1850 : Nonempty TopologyByExample.MisraE0 := condition73
  let : Nonempty TopologyByExample.MisraE0 := h1850
  have h1849 : Nonempty (sp66) := inferInstance
  exact h1849
private theorem fact870 : ¬(T1Space (sp44)) :=
  have _h1851 : Nonempty (sp66) := condition869
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1854 : Nonempty (sp66) := condition869
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact872 : ¬(T2Space (sp44)) :=
  have _h1857 : Nonempty (sp66) := condition869
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact873 : TopologyByExample.DSpace (sp44) :=
  propLogic31 _ _ fact792 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact874 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic30 _ _ fact793 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact875 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic30 _ _ fact794 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic30 _ _ fact795 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic30 _ _ fact796 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic30 _ _ fact797 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic30 _ _ fact798 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact880 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic30 _ _ fact799 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact881 : CompactSpace (sp44) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact882 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic30 _ _ fact801 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact883 : ¬(PrespectralSpace (sp44)) :=
  propLogic30 _ _ fact802 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact884 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic31 _ _ fact803 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic30 _ _ fact804 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1886 : Nonempty (sp66) := condition869
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact887 : ¬(Finite (sp44)) :=
  propLogic30 _ _ fact806 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact888 : ¬(Countable (sp44)) :=
  propLogic30 _ _ fact807 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact889 : ¬(FirstCountableTopology (sp44)) :=
  propLogic30 _ _ fact808 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact890 : ¬(SecondCountableTopology (sp44)) :=
  propLogic30 _ _ fact809 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact891 : BaireSpace (sp44) :=
  propLogic31 _ _ fact810 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact892 : T0Space (sp44) :=
  propLogic31 _ _ fact811 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact893 : TopologyByExample.TDSpace (sp63) :=
  propLogic31 _ _ Shared02.fact238 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact894 : ¬(T1Space (sp63)) :=
  have _h1903 : Nonempty TopologyByExample.MisraE0 := condition73
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact895 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1906 : Nonempty TopologyByExample.MisraE0 := condition73
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact896 : ¬(T2Space (sp63)) :=
  have _h1909 : Nonempty TopologyByExample.MisraE0 := condition73
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact897 : TopologyByExample.DSpace (sp63) :=
  propLogic31 _ _ Shared02.fact251 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact898 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic31 _ _ Shared02.fact259 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact899 : TopologyByExample.SoberSpace (sp63) :=
  propLogic31 _ _ Shared02.fact243 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact900 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic30 _ _ Shared02.fact228 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact901 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic30 _ _ Shared02.fact257 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic30 _ _ Shared02.fact236 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact903 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic30 _ _ Shared02.fact239 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact904 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic30 _ _ Shared02.fact247 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact905 : CompactSpace (sp63) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact906 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic30 _ _ Shared02.fact246 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact907 : ¬(PrespectralSpace (sp63)) :=
  propLogic30 _ _ Shared02.fact235 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact908 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic31 _ _ Shared02.fact240 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact909 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic30 _ _ Shared02.fact256 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1938 : Nonempty TopologyByExample.MisraE0 := condition73
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact911 : ¬(Finite (sp63)) :=
  propLogic30 _ _ Shared02.fact253 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact912 : ¬(Countable (sp63)) :=
  propLogic30 _ _ Shared02.fact250 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact913 : ¬(FirstCountableTopology (sp63)) :=
  propLogic30 _ _ Shared02.fact255 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact914 : ¬(SecondCountableTopology (sp63)) :=
  propLogic30 _ _ Shared02.fact258 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact915 : BaireSpace (sp63) :=
  propLogic31 _ _ Shared02.fact237 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact916 : T0Space (sp63) :=
  propLogic31 _ _ Shared02.fact231 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact917 : TopologyByExample.TDSpace (sp52) :=
  propLogic59 _ _ _ Shared00.fact258 Shared02.fact309 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact918 : T1Space (sp52) :=
  propLogic59 _ _ _ Shared00.fact254 Shared02.fact299 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic33 _ _ _ Shared02.fact305 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact920 : ¬(T2Space (sp52)) :=
  propLogic33 _ _ _ Shared02.fact312 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact921 : TopologyByExample.DSpace (sp52) :=
  propLogic59 _ _ _ Shared00.fact255 Shared02.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact922 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic59 _ _ _ Shared00.fact261 Shared02.fact313 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact923 : TopologyByExample.SoberSpace (sp52) :=
  propLogic59 _ _ _ Shared00.fact251 Shared02.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact924 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic37 _ _ _ Shared00.fact238 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact925 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact926 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact241 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact927 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact928 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact929 : ¬(CompactSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact930 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact931 : ¬(PrespectralSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact932 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic59 _ _ _ Shared00.fact247 Shared02.fact289 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic37 _ _ _ Shared00.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic33 _ _ _ Shared02.fact314 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact935 : ¬(Finite (sp52)) :=
  propLogic37 _ _ _ Shared00.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact936 : Countable (sp52) :=
  propLogic59 _ _ _ Shared00.fact253 Shared02.fact298 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact937 : ¬(FirstCountableTopology (sp52)) :=
  propLogic33 _ _ _ Shared02.fact304 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact938 : ¬(SecondCountableTopology (sp52)) :=
  propLogic33 _ _ _ Shared02.fact307 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact939 : BaireSpace (sp52) :=
  propLogic59 _ _ _ Shared00.fact243 Shared02.fact287 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact940 : T0Space (sp52) :=
  propLogic59 _ _ _ Shared00.fact260 Shared02.fact311 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact941 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic30 _ _ fact244 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact942 : ¬(T1Space (sp5)) :=
  have _h2003 : Nonempty (sp17) := condition343
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp17)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2006 : Nonempty (sp17) := condition343
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp17)))
private theorem fact944 : ¬(T2Space (sp5)) :=
  have _h2009 : Nonempty (sp17) := condition343
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp17)))
private theorem fact945 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic30 _ _ fact248 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact946 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic30 _ _ fact249 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact947 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic30 _ _ fact250 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact948 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic95 _ _ fact251 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact949 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic96 _ _ _ fact252 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact950 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic30 _ _ fact253 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact951 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic30 _ _ fact254 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact952 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic31 _ _ fact255 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact953 : ¬(CompactSpace (sp5)) :=
  propLogic30 _ _ fact256 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact954 : LocallyCompactSpace (sp5) :=
  propLogic31 _ _ fact257 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact955 : ¬(PrespectralSpace (sp5)) :=
  propLogic30 _ _ fact258 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact956 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic30 _ _ fact259 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact957 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic30 _ _ fact260 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact958 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2038 : Nonempty (sp17) := condition343
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact959 : ¬(Finite (sp5)) :=
  propLogic30 _ _ fact262 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact960 : ¬(Countable (sp5)) :=
  propLogic30 _ _ fact263 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact961 : FirstCountableTopology (sp5) :=
  propLogic31 _ _ fact264 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact962 : ¬(SecondCountableTopology (sp5)) :=
  propLogic30 _ _ fact265 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact963 : BaireSpace (sp5) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact964 : T0Space (sp5) :=
  propLogic31 _ _ fact267 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact965 : TopologyByExample.TDSpace (sp12) :=
  propLogic31 _ _ fact317 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition966 : Nonempty (sp34) := by
  have h2056 : Nonempty TopologyByExample.LongRay := condition342
  let : Nonempty TopologyByExample.LongRay := h2056
  have h2055 : Nonempty (sp34) := inferInstance
  exact h2055
private theorem fact967 : ¬(T1Space (sp12)) :=
  have _h2057 : Nonempty (sp34) := condition966
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact968 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2060 : Nonempty (sp34) := condition966
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact969 : ¬(T2Space (sp12)) :=
  have _h2063 : Nonempty (sp34) := condition966
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact970 : TopologyByExample.DSpace (sp12) :=
  propLogic31 _ _ fact321 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact971 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic30 _ _ fact322 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact972 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic30 _ _ fact323 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact973 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic95 _ _ fact324 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact974 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic96 _ _ _ fact325 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact975 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic30 _ _ fact326 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact976 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic30 _ _ fact327 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact977 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic31 _ _ fact328 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact978 : ¬(CompactSpace (sp12)) :=
  propLogic30 _ _ fact329 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact979 : LocallyCompactSpace (sp12) :=
  propLogic31 _ _ fact330 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact980 : ¬(PrespectralSpace (sp12)) :=
  propLogic30 _ _ fact331 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact981 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic30 _ _ fact332 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact982 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic30 _ _ fact333 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact983 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2092 : Nonempty (sp34) := condition966
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact984 : ¬(Finite (sp12)) :=
  propLogic30 _ _ fact335 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact985 : ¬(Countable (sp12)) :=
  propLogic30 _ _ fact336 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact986 : FirstCountableTopology (sp12) :=
  propLogic31 _ _ fact337 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact987 : ¬(SecondCountableTopology (sp12)) :=
  propLogic30 _ _ fact338 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact988 : BaireSpace (sp12) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact989 : T0Space (sp12) :=
  propLogic31 _ _ fact340 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact990 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic33 _ _ _ Shared02.fact742 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : ¬(T1Space (sp28)) :=
  propLogic33 _ _ _ Shared02.fact745 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic33 _ _ _ Shared02.fact735 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : ¬(T2Space (sp28)) :=
  propLogic33 _ _ _ Shared02.fact746 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : TopologyByExample.DSpace (sp28) :=
  propLogic59 _ _ _ fact296 Shared02.fact731 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : TopologyByExample.WellFilteredSpace TopologyByExample.LongRay :=
  propLogic2 _ _ Shared03.fact159 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact996 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic59 _ _ _ fact995 Shared02.fact747 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : TopologyByExample.SoberSpace TopologyByExample.LongRay :=
  propLogic1 _ _ Shared03.fact153 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.LongRay)))
private theorem fact998 : TopologyByExample.SoberSpace (sp28) :=
  propLogic59 _ _ _ fact997 Shared02.fact741 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic37 _ _ _ Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic59 _ _ _ Shared03.fact173 Shared02.fact729 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : ¬(CompactSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : LocallyCompactSpace (sp28) :=
  propLogic59 _ _ _ Shared03.fact172 Shared02.fact736 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : ¬(PrespectralSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic33 _ _ _ Shared02.fact723 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic37 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(Finite (sp28)) :=
  propLogic37 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(Countable (sp28)) :=
  propLogic37 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : FirstCountableTopology (sp28) :=
  propLogic59 _ _ _ Shared03.fact178 Shared02.fact734 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : ¬(SecondCountableTopology (sp28)) :=
  propLogic37 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact1015 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1014 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1016 : BaireSpace TopologyByExample.LongRay :=
  propLogic28 _ _ _ fact1015 Shared03.fact171 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1017 : BaireSpace (sp28) :=
  propLogic59 _ _ _ fact1016 Shared02.fact716 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1018 : T0Space (sp28) :=
  propLogic59 _ _ _ Shared03.fact182 Shared02.fact744 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : TopologyByExample.TDSpace (sp47) :=
  propLogic28 _ _ _ Shared03.fact166 Shared03.fact601 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1020 : ¬(T1Space (sp47)) :=
  have _h2165 : Nonempty TopologyByExample.LongRay := condition342
  have _h2166 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic47 _ _ _ Shared03.fact632 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1021 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h2169 : Nonempty TopologyByExample.LongRay := condition342
  have _h2170 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic48 _ _ _ Shared01.fact133 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1022 : ¬(T2Space (sp47)) :=
  have _h2173 : Nonempty TopologyByExample.LongRay := condition342
  have _h2174 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic47 _ _ _ Shared01.fact140 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1023 : TopologyByExample.DSpace (sp47) :=
  propLogic28 _ _ _ fact296 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1024 : TopologyByExample.SoberSpace (sp47) :=
  propLogic28 _ _ _ fact997 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1025 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic2 _ _ fact1024 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact1026 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h2183 : Nonempty TopologyByExample.LongRay := condition342
  have _h2184 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared03.fact158 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1027 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h2187 : Nonempty TopologyByExample.LongRay := condition342
  have _h2188 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic46 _ _ _ _ _ Shared03.fact180 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1028 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h2191 : Nonempty TopologyByExample.LongRay := condition342
  have _h2192 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared03.fact165 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1029 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h2195 : Nonempty TopologyByExample.LongRay := condition342
  have _h2196 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared03.fact167 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1030 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic28 _ _ _ Shared03.fact173 Shared03.fact586 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1031 : ¬(CompactSpace (sp47)) :=
  have _h2201 : Nonempty TopologyByExample.LongRay := condition342
  have _h2202 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared03.fact169 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1032 : LocallyCompactSpace (sp47) :=
  propLogic28 _ _ _ Shared03.fact172 Shared03.fact571 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1033 : ¬(PrespectralSpace (sp47)) :=
  have _h2207 : Nonempty TopologyByExample.LongRay := condition342
  have _h2208 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared03.fact164 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1034 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h2211 : Nonempty TopologyByExample.LongRay := condition342
  have _h2212 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic43 _ _ _ _ _ Shared03.fact580 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1035 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h2215 : Nonempty TopologyByExample.LongRay := condition342
  have _h2216 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared03.fact179 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1036 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2219 : Nonempty TopologyByExample.LongRay := condition342
  have _h2220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared03.fact163 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1037 : ¬(Finite (sp47)) :=
  have _h2223 : Nonempty TopologyByExample.LongRay := condition342
  have _h2224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared03.fact177 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1038 : ¬(Countable (sp47)) :=
  have _h2227 : Nonempty TopologyByExample.LongRay := condition342
  have _h2228 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared03.fact176 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1039 : FirstCountableTopology (sp47) :=
  propLogic28 _ _ _ Shared03.fact178 Shared03.fact591 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1040 : ¬(SecondCountableTopology (sp47)) :=
  have _h2233 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic38 _ _ Shared03.fact181 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1041 : BaireSpace (sp47) :=
  have _h2236 : Nonempty TopologyByExample.LongRay := condition342
  have _h2237 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic42 _ _ _ _ _ _ _ fact1016 Shared03.fact571 Shared03.fact575 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1042 : T0Space (sp47) :=
  propLogic28 _ _ _ Shared03.fact182 Shared03.fact600 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1043 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic62 _ _ fact341 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact1044 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic62 _ _ fact347 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1045 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact1044 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1046 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic62 _ _ fact358 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1047 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact1046 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1048 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic35 _ («conditional_rule.closed-extension-path-connected» (X := (sp8)))
private theorem fact1049 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h2256 : Nonempty (sp17) := condition343
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp17)))
private theorem fact1050 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic38 _ _ fact1049 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp8)))
private theorem fact1051 : ¬(T2Space (sp1)) :=
  propLogic22 _ _ _ fact1048 fact1050 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1052 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic62 _ _ fact348 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1053 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic62 _ _ fact349 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1054 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic38 _ _ fact350 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1055 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact351 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1056 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic62 _ _ fact352 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1057 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic62 _ _ fact353 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1058 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic63 _ _ fact354 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1059 : CompactSpace (sp1) :=
  propLogic63 _ _ fact355 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1060 : LocallyCompactSpace (sp1) :=
  propLogic63 _ _ fact356 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1061 : ¬(PrespectralSpace (sp1)) :=
  propLogic62 _ _ fact357 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1062 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic62 _ _ fact359 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1063 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic22 _ _ _ fact1060 fact1061 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp1)))
private theorem fact1064 : ¬(Finite (sp1)) :=
  propLogic62 _ _ fact361 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1065 : ¬(Countable (sp1)) :=
  propLogic62 _ _ fact362 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1066 : FirstCountableTopology (sp1) :=
  propLogic63 _ _ fact363 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1067 : ¬(SecondCountableTopology (sp1)) :=
  propLogic62 _ _ fact364 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1068 : BaireSpace (sp1) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1069 : T0Space (sp1) :=
  propLogic63 _ _ fact366 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1070 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic30 _ _ fact367 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact1071 : ¬(T1Space (sp29)) :=
  have _h2299 : Nonempty (sp56) := condition464
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1072 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h2302 : Nonempty (sp56) := condition464
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1073 : ¬(T2Space (sp29)) :=
  have _h2305 : Nonempty (sp56) := condition464
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1074 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic30 _ _ fact371 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1075 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic30 _ _ fact372 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1076 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic30 _ _ fact373 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1077 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic95 _ _ fact374 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1078 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic96 _ _ _ fact375 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1079 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic30 _ _ fact376 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1080 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic30 _ _ fact377 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1081 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic31 _ _ fact378 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1082 : ¬(CompactSpace (sp29)) :=
  propLogic30 _ _ fact379 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1083 : LocallyCompactSpace (sp29) :=
  propLogic31 _ _ fact380 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1084 : ¬(PrespectralSpace (sp29)) :=
  propLogic30 _ _ fact381 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1085 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic31 _ _ fact382 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1086 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic30 _ _ fact383 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1087 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h2334 : Nonempty (sp56) := condition464
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1088 : ¬(Finite (sp29)) :=
  propLogic30 _ _ fact385 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1089 : ¬(Countable (sp29)) :=
  propLogic30 _ _ fact386 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1090 : FirstCountableTopology (sp29) :=
  propLogic31 _ _ fact387 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1091 : ¬(SecondCountableTopology (sp29)) :=
  propLogic30 _ _ fact388 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1092 : BaireSpace (sp29) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1093 : T0Space (sp29) :=
  propLogic31 _ _ fact390 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1094 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic30 _ _ fact391 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1095 : Nonempty (sp37) := by
  have h2352 : Nonempty TopologyByExample.LongRay := condition342
  let : Nonempty TopologyByExample.LongRay := h2352
  have h2351 : Nonempty (sp37) := inferInstance
  exact h2351
private theorem fact1096 : ¬(T1Space (sp13)) :=
  have _h2353 : Nonempty (sp37) := condition1095
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1097 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2356 : Nonempty (sp37) := condition1095
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1098 : ¬(T2Space (sp13)) :=
  have _h2359 : Nonempty (sp37) := condition1095
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1099 : TopologyByExample.DSpace (sp13) :=
  propLogic31 _ _ fact395 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1100 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic30 _ _ fact396 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1101 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic30 _ _ fact397 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1102 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic95 _ _ fact398 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1103 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic96 _ _ _ fact399 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1104 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic30 _ _ fact400 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1105 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic30 _ _ fact401 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1106 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic31 _ _ fact402 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1107 : ¬(CompactSpace (sp13)) :=
  propLogic30 _ _ fact403 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1108 : LocallyCompactSpace (sp13) :=
  propLogic31 _ _ fact404 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1109 : ¬(PrespectralSpace (sp13)) :=
  propLogic30 _ _ fact405 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1110 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic31 _ _ fact406 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1111 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic30 _ _ fact407 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1112 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2388 : Nonempty (sp37) := condition1095
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1113 : ¬(Finite (sp13)) :=
  propLogic30 _ _ fact409 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1114 : ¬(Countable (sp13)) :=
  propLogic30 _ _ fact410 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1115 : FirstCountableTopology (sp13) :=
  propLogic31 _ _ fact411 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1116 : ¬(SecondCountableTopology (sp13)) :=
  propLogic30 _ _ fact412 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1117 : BaireSpace (sp13) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1118 : T0Space (sp13) :=
  propLogic31 _ _ fact414 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1119 : TopologyByExample.TDSpace (sp38) :=
  propLogic31 _ _ fact439 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1120 : ¬(T1Space (sp38)) :=
  have _h2405 : Nonempty (sp64) := condition489
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1121 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2408 : Nonempty (sp64) := condition489
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1122 : ¬(T2Space (sp38)) :=
  have _h2411 : Nonempty (sp64) := condition489
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1123 : TopologyByExample.DSpace (sp38) :=
  propLogic31 _ _ fact443 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1124 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic30 _ _ fact444 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1125 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic30 _ _ fact445 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1126 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic95 _ _ fact446 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1127 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic96 _ _ _ fact447 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1128 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic30 _ _ fact448 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1129 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic30 _ _ fact449 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1130 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic31 _ _ fact450 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1131 : ¬(CompactSpace (sp38)) :=
  propLogic30 _ _ fact451 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1132 : LocallyCompactSpace (sp38) :=
  propLogic31 _ _ fact452 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1133 : ¬(PrespectralSpace (sp38)) :=
  propLogic30 _ _ fact453 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1134 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic31 _ _ fact454 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1135 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic30 _ _ fact455 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1136 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2440 : Nonempty (sp64) := condition489
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1137 : ¬(Finite (sp38)) :=
  propLogic30 _ _ fact457 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1138 : ¬(Countable (sp38)) :=
  propLogic30 _ _ fact458 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1139 : FirstCountableTopology (sp38) :=
  propLogic31 _ _ fact459 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1140 : ¬(SecondCountableTopology (sp38)) :=
  propLogic30 _ _ fact460 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1141 : BaireSpace (sp38) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1142 : T0Space (sp38) :=
  propLogic31 _ _ fact462 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1143 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic47 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1144 : ¬(T1Space (sp55)) :=
  propLogic47 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1145 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic47 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1146 : ¬(T2Space (sp55)) :=
  propLogic47 _ _ _ Shared03.fact987 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1147 : TopologyByExample.DSpace (sp55) :=
  propLogic60 _ _ _ fact296 Shared03.fact423 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1148 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic60 _ _ _ fact995 Shared03.fact461 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1149 : TopologyByExample.SoberSpace (sp55) :=
  propLogic60 _ _ _ fact997 Shared03.fact460 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1150 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic44 _ _ _ Shared03.fact158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1151 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact180 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1152 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1153 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1154 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic60 _ _ _ Shared03.fact173 Shared03.fact533 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1155 : ¬(CompactSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact169 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1156 : LocallyCompactSpace (sp55) :=
  propLogic60 _ _ _ Shared03.fact172 Shared03.fact532 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1157 : ¬(PrespectralSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1158 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic60 _ _ _ Shared03.fact168 Shared03.fact405 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1159 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1160 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic44 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1161 : ¬(Finite (sp55)) :=
  propLogic44 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1162 : ¬(Countable (sp55)) :=
  propLogic44 _ _ _ Shared03.fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1163 : FirstCountableTopology (sp55) :=
  propLogic60 _ _ _ Shared03.fact178 Shared03.fact559 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1164 : ¬(SecondCountableTopology (sp55)) :=
  propLogic44 _ _ _ Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : BaireSpace (sp55) :=
  propLogic60 _ _ _ fact1016 Shared02.fact269 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : T0Space (sp55) :=
  propLogic60 _ _ _ Shared03.fact182 Shared03.fact454 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : TopologyByExample.TDSpace (sp59) :=
  propLogic63 _ _ Shared03.fact166 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1168 : ¬(T1Space (sp59)) :=
  have _h2505 : Nonempty TopologyByExample.LongRay := condition342
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1169 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2508 : Nonempty TopologyByExample.LongRay := condition342
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1170 : ¬(T2Space (sp59)) :=
  have _h2511 : Nonempty TopologyByExample.LongRay := condition342
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1171 : TopologyByExample.DSpace (sp59) :=
  propLogic63 _ _ fact296 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1172 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic63 _ _ fact995 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1173 : TopologyByExample.SoberSpace (sp59) :=
  propLogic63 _ _ fact997 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1174 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic38 _ _ Shared03.fact158 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1175 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic97 _ _ _ Shared03.fact180 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1176 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic62 _ _ Shared03.fact165 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1177 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic62 _ _ Shared03.fact167 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1178 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic63 _ _ Shared03.fact173 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1179 : ¬(CompactSpace (sp59)) :=
  propLogic62 _ _ Shared03.fact169 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1180 : LocallyCompactSpace (sp59) :=
  propLogic63 _ _ Shared03.fact172 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1181 : ¬(PrespectralSpace (sp59)) :=
  propLogic62 _ _ Shared03.fact164 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1182 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic63 _ _ Shared03.fact168 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1183 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic62 _ _ Shared03.fact179 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1184 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2540 : Nonempty TopologyByExample.LongRay := condition342
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1185 : ¬(Finite (sp59)) :=
  propLogic62 _ _ Shared03.fact177 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1186 : ¬(Countable (sp59)) :=
  propLogic62 _ _ Shared03.fact176 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1187 : FirstCountableTopology (sp59) :=
  propLogic63 _ _ Shared03.fact178 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1188 : ¬(SecondCountableTopology (sp59)) :=
  propLogic62 _ _ Shared03.fact181 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1189 : BaireSpace (sp59) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1190 : T0Space (sp59) :=
  propLogic63 _ _ Shared03.fact182 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1191 : TopologyByExample.TDSpace (sp62) :=
  propLogic31 _ _ Shared03.fact166 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1192 : ¬(T1Space (sp62)) :=
  have _h2557 : Nonempty TopologyByExample.LongRay := condition342
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1193 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2560 : Nonempty TopologyByExample.LongRay := condition342
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1194 : ¬(T2Space (sp62)) :=
  have _h2563 : Nonempty TopologyByExample.LongRay := condition342
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1195 : TopologyByExample.DSpace (sp62) :=
  propLogic31 _ _ fact296 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1196 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic31 _ _ fact995 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1197 : TopologyByExample.SoberSpace (sp62) :=
  propLogic31 _ _ fact997 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1198 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic30 _ _ Shared03.fact158 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1199 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic30 _ _ Shared03.fact180 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1200 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic30 _ _ Shared03.fact165 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1201 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic30 _ _ Shared03.fact167 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1202 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic31 _ _ Shared03.fact173 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1203 : CompactSpace (sp62) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1204 : LocallyCompactSpace (sp62) :=
  propLogic31 _ _ Shared03.fact172 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1205 : ¬(PrespectralSpace (sp62)) :=
  propLogic30 _ _ Shared03.fact164 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1206 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic31 _ _ Shared03.fact168 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1207 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic30 _ _ Shared03.fact179 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1208 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2592 : Nonempty TopologyByExample.LongRay := condition342
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1209 : ¬(Finite (sp62)) :=
  propLogic30 _ _ Shared03.fact177 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1210 : ¬(Countable (sp62)) :=
  propLogic30 _ _ Shared03.fact176 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1211 : FirstCountableTopology (sp62) :=
  propLogic31 _ _ Shared03.fact178 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1212 : ¬(SecondCountableTopology (sp62)) :=
  propLogic30 _ _ Shared03.fact181 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1213 : BaireSpace (sp62) :=
  propLogic31 _ _ fact1016 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1214 : T0Space (sp62) :=
  propLogic31 _ _ Shared03.fact182 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1215 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
private theorem fact1216 : T2Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1215 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
private theorem fact1217 : T1Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1216 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
private theorem fact1218 : TopologyByExample.TDSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1217 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MichaelLine)))
private theorem fact1219 : TopologyByExample.KCSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1216 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MichaelLine)))
private theorem fact1220 : TopologyByExample.DSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1217 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact1221 : TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact1219 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MichaelLine)))
private theorem fact1222 : TopologyByExample.SoberSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1216 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MichaelLine)))
private theorem fact1223 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
private theorem fact1224 : ¬(LocallyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1223 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1225 : ¬(AlexandrovDiscrete TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1224 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1226 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine) :=
  propLogic11 _ _ _ fact1218 fact1225 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MichaelLine)))
private theorem fact1227 : ¬(TopologyByExample.CSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1224 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1228 : ¬(TopologyByExample.BSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1227 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact1229 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine) :=
  propLogic10 _ _ _ fact1222 fact1224 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1230 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1223 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1231 : ¬(PrespectralSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1224 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1232 : TopologyByExample.CoherentSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1219 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MichaelLine)))
private theorem fact1233 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1230 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1234 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
private theorem fact1235 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MichaelLine) := TopologyByExample.HomeoGroups.michaelLine_not_compactOpenHomeoGroup
private theorem fact1236 : ¬(Finite TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1235 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.MichaelLine)))
private theorem fact1237 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
private theorem fact1238 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1237 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
private theorem fact1239 : ¬(Countable TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1238 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact1240 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
private theorem fact1241 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1238 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact1242 : BaireSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instBaireSpace
private theorem fact1243 : T0Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1217 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
private theorem fact1244 : TopologyByExample.TDSpace (sp49) :=
  propLogic29 _ _ _ Shared00.fact258 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1245 : T1Space (sp49) :=
  propLogic29 _ _ _ Shared00.fact254 Shared03.fact337 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1246 : Nonempty TopologyByExample.MetricFan := by
  have h2655 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h2655
private theorem fact1247 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2656 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2657 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic39 _ _ _ Shared03.fact748 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1248 : ¬(T2Space (sp49)) :=
  have _h2660 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2661 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact755 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1249 : TopologyByExample.DSpace (sp49) :=
  propLogic29 _ _ _ Shared00.fact255 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1250 : TopologyByExample.SoberSpace (sp49) :=
  propLogic29 _ _ _ Shared00.fact251 Shared03.fact546 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1251 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic2 _ _ fact1250 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1252 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2670 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2671 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact340 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1253 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2674 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2675 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic41 _ _ _ _ _ Shared03.fact373 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1254 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2678 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2679 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact345 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1255 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2682 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2683 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact344 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1256 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  have _h2686 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2687 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic37 _ _ _ Shared00.fact252 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1257 : ¬(CompactSpace (sp49)) :=
  have _h2690 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2691 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic37 _ _ _ Shared00.fact249 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1258 : ¬(LocallyCompactSpace (sp49)) :=
  have _h2694 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2695 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic99 _ _ _ Shared00.fact237 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1259 : ¬(PrespectralSpace (sp49)) :=
  have _h2698 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2699 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic37 _ _ _ Shared00.fact250 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1260 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h2702 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2703 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic53 _ _ _ _ _ Shared03.fact352 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1261 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2706 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2707 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact370 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1262 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2710 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2711 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact338 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1263 : ¬(Finite (sp49)) :=
  have _h2714 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2715 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact361 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1264 : ¬(Countable (sp49)) :=
  have _h2718 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2719 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic33 _ _ _ Shared03.fact355 («conditional_rule.product-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1265 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic1 _ _ Shared00.fact244 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1266 : FirstCountableTopology (sp49) :=
  propLogic29 _ _ _ fact1265 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1267 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic21 _ _ _ Shared00.fact253 fact1265 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1268 : SecondCountableTopology (sp49) :=
  propLogic29 _ _ _ fact1267 Shared03.fact364 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1269 : BaireSpace (sp49) :=
  have _h2730 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2731 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  propLogic54 _ _ _ _ _ _ _ Shared00.fact243 Shared03.fact545 Shared03.fact547 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1270 : T0Space (sp49) :=
  propLogic29 _ _ _ Shared00.fact260 Shared03.fact383 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1271 : TopologyByExample.TDSpace (sp19) :=
  propLogic31 _ _ fact1244 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1272 : Nonempty (sp49) := by
  have h2739 : Nonempty TopologyByExample.MetricFan := condition1246
  let : Nonempty TopologyByExample.MetricFan := h2739
  have h2740 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition636
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2740
  have h2738 : Nonempty (sp49) := inferInstance
  exact h2738
private theorem fact1273 : ¬(T1Space (sp19)) :=
  have _h2741 : Nonempty (sp49) := condition1272
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact1274 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2744 : Nonempty (sp49) := condition1272
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact1275 : ¬(T2Space (sp19)) :=
  have _h2747 : Nonempty (sp49) := condition1272
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact1276 : TopologyByExample.DSpace (sp19) :=
  propLogic31 _ _ fact1249 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact1277 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic31 _ _ fact1251 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact1278 : TopologyByExample.SoberSpace (sp19) :=
  propLogic31 _ _ fact1250 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact1279 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic30 _ _ fact1252 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact1280 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic30 _ _ fact1253 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact1281 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic30 _ _ fact1254 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact1282 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic30 _ _ fact1255 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact1283 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic30 _ _ fact1256 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact1284 : CompactSpace (sp19) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact1285 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic30 _ _ fact1258 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact1286 : ¬(PrespectralSpace (sp19)) :=
  propLogic30 _ _ fact1259 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact1287 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic30 _ _ fact1260 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact1288 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic30 _ _ fact1261 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact1289 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2776 : Nonempty (sp49) := condition1272
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1290 : ¬(Finite (sp19)) :=
  propLogic30 _ _ fact1263 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact1291 : ¬(Countable (sp19)) :=
  propLogic30 _ _ fact1264 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact1292 : FirstCountableTopology (sp19) :=
  propLogic31 _ _ fact1266 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact1293 : SecondCountableTopology (sp19) :=
  propLogic31 _ _ fact1268 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact1294 : BaireSpace (sp19) :=
  propLogic31 _ _ fact1269 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact1295 : T0Space (sp19) :=
  propLogic31 _ _ fact1270 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact1296 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic33 _ _ _ Shared01.fact932 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1297 : ¬(T1Space (sp4)) :=
  propLogic33 _ _ _ Shared01.fact935 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1298 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic33 _ _ _ Shared01.fact926 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1299 : ¬(T2Space (sp4)) :=
  propLogic33 _ _ _ Shared01.fact936 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1300 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic33 _ _ _ Shared01.fact923 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1301 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic33 _ _ _ Shared01.fact937 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1302 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic33 _ _ _ Shared01.fact930 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1303 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic37 _ _ _ Shared00.fact238 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1304 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1305 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact241 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1306 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1307 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1308 : ¬(CompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1309 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1310 : ¬(PrespectralSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1311 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic33 _ _ _ Shared01.fact920 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1312 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic37 _ _ _ Shared00.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1313 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic33 _ _ _ Shared01.fact938 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1314 : ¬(Finite (sp4)) :=
  propLogic37 _ _ _ Shared00.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1315 : Countable (sp4) :=
  propLogic59 _ _ _ Shared00.fact253 Shared01.fact922 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1316 : FirstCountableTopology (sp4) :=
  propLogic59 _ _ _ fact1265 Shared01.fact925 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1317 : SecondCountableTopology (sp4) :=
  propLogic59 _ _ _ fact1267 Shared01.fact929 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1318 : BaireSpace (sp4) :=
  propLogic59 _ _ _ Shared00.fact243 Shared01.fact918 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1319 : T0Space (sp4) :=
  propLogic59 _ _ _ Shared00.fact260 Shared01.fact934 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1320 : TopologyByExample.TDSpace (sp14) :=
  propLogic74 _ _ _ Shared00.fact258 Shared00.fact438 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1321 : ¬(T1Space (sp14)) :=
  propLogic75 _ _ _ Shared00.fact440 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1322 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic75 _ _ _ Shared00.fact432 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1323 : ¬(T2Space (sp14)) :=
  propLogic75 _ _ _ Shared00.fact441 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1324 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic75 _ _ _ Shared00.fact429 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1325 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic75 _ _ _ Shared00.fact442 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1326 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic75 _ _ _ Shared00.fact435 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1327 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic76 _ _ _ Shared00.fact238 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1328 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic76 _ _ _ Shared00.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1329 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic76 _ _ _ Shared00.fact241 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1330 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic76 _ _ _ Shared00.fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1331 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic76 _ _ _ Shared00.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1332 : ¬(CompactSpace (sp14)) :=
  propLogic76 _ _ _ Shared00.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1333 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic76 _ _ _ Shared00.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1334 : ¬(PrespectralSpace (sp14)) :=
  propLogic76 _ _ _ Shared00.fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1335 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic75 _ _ _ Shared00.fact424 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1336 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic76 _ _ _ Shared00.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1337 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic75 _ _ _ Shared00.fact443 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1338 : ¬(Finite (sp14)) :=
  propLogic76 _ _ _ Shared00.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1339 : Countable (sp14) :=
  propLogic74 _ _ _ Shared00.fact253 Shared00.fact428 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1340 : FirstCountableTopology (sp14) :=
  propLogic74 _ _ _ fact1265 Shared00.fact431 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1341 : SecondCountableTopology (sp14) :=
  propLogic74 _ _ _ fact1267 Shared00.fact434 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1342 : BaireSpace (sp14) :=
  propLogic74 _ _ _ Shared00.fact243 Shared00.fact422 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1343 : T0Space (sp14) :=
  propLogic74 _ _ _ Shared00.fact260 Shared00.fact439 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1344 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic33 _ _ _ Shared02.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1345 : ¬(T1Space (sp20)) :=
  propLogic33 _ _ _ Shared02.fact675 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1346 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic33 _ _ _ Shared02.fact663 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1347 : ¬(T2Space (sp20)) :=
  propLogic33 _ _ _ Shared02.fact676 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1348 : TopologyByExample.DSpace (sp20) :=
  propLogic59 _ _ _ Shared00.fact255 Shared02.fact659 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1349 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic59 _ _ _ Shared00.fact261 Shared02.fact677 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1350 : TopologyByExample.SoberSpace (sp20) :=
  propLogic59 _ _ _ Shared00.fact251 Shared02.fact671 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1351 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic37 _ _ _ Shared00.fact238 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1352 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic37 _ _ _ Shared00.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1353 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic37 _ _ _ Shared00.fact241 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1354 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic37 _ _ _ Shared00.fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1355 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic37 _ _ _ Shared00.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1356 : ¬(CompactSpace (sp20)) :=
  propLogic37 _ _ _ Shared00.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1357 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic37 _ _ _ Shared00.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1358 : ¬(PrespectralSpace (sp20)) :=
  propLogic37 _ _ _ Shared00.fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1359 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic33 _ _ _ Shared02.fact648 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1360 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic37 _ _ _ Shared00.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1361 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic33 _ _ _ Shared02.fact678 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1362 : ¬(Finite (sp20)) :=
  propLogic37 _ _ _ Shared00.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1363 : Countable (sp20) :=
  propLogic59 _ _ _ Shared00.fact253 Shared02.fact657 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1364 : FirstCountableTopology (sp20) :=
  propLogic59 _ _ _ fact1265 Shared02.fact662 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1365 : SecondCountableTopology (sp20) :=
  propLogic59 _ _ _ fact1267 Shared02.fact669 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1366 : BaireSpace (sp20) :=
  propLogic59 _ _ _ Shared00.fact243 Shared02.fact644 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1367 : T0Space (sp20) :=
  propLogic59 _ _ _ Shared00.fact260 Shared02.fact674 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1368 : TopologyByExample.TDSpace (sp46) :=
  propLogic28 _ _ _ Shared00.fact258 Shared03.fact601 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1369 : ¬(T1Space (sp46)) :=
  have _h2937 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2938 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic47 _ _ _ Shared03.fact632 («conditional_rule.product-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1370 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2941 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2942 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic48 _ _ _ Shared01.fact133 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1371 : ¬(T2Space (sp46)) :=
  have _h2945 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2946 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic47 _ _ _ Shared01.fact140 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1372 : TopologyByExample.DSpace (sp46) :=
  propLogic28 _ _ _ Shared00.fact255 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1373 : TopologyByExample.SoberSpace (sp46) :=
  propLogic28 _ _ _ Shared00.fact251 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1374 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic2 _ _ fact1373 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp46)))
private theorem fact1375 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h2955 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2956 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared00.fact238 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1376 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h2959 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2960 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic46 _ _ _ _ _ Shared00.fact259 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1377 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h2963 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2964 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared00.fact241 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1378 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h2967 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2968 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared00.fact240 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1379 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  have _h2971 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2972 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared00.fact252 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1380 : ¬(CompactSpace (sp46)) :=
  have _h2975 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2976 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared00.fact249 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1381 : ¬(LocallyCompactSpace (sp46)) :=
  have _h2979 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2980 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic45 _ _ _ Shared00.fact237 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1382 : ¬(PrespectralSpace (sp46)) :=
  have _h2983 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2984 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared00.fact250 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1383 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h2987 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2988 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic43 _ _ _ _ _ Shared03.fact580 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1384 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h2991 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2992 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared00.fact257 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1385 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2995 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h2996 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic47 _ _ _ Shared01.fact143 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1386 : ¬(Finite (sp46)) :=
  have _h2999 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h3000 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic44 _ _ _ Shared00.fact256 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1387 : Countable (sp46) :=
  propLogic28 _ _ _ Shared00.fact253 Shared03.fact617 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1388 : FirstCountableTopology (sp46) :=
  propLogic28 _ _ _ fact1265 Shared03.fact591 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1389 : SecondCountableTopology (sp46) :=
  propLogic28 _ _ _ fact1267 Shared03.fact627 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1390 : BaireSpace (sp46) :=
  have _h3009 : Nonempty TopologyByExample.MetricFan := condition1246
  have _h3010 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition610
  propLogic42 _ _ _ _ _ _ _ Shared00.fact243 Shared03.fact571 Shared03.fact575 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1391 : T0Space (sp46) :=
  propLogic28 _ _ _ Shared00.fact260 Shared03.fact600 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1392 : TopologyByExample.TDSpace (sp54) :=
  propLogic60 _ _ _ Shared00.fact258 Shared02.fact754 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1393 : T1Space (sp54) :=
  propLogic60 _ _ _ Shared00.fact254 Shared02.fact748 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1394 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic47 _ _ _ Shared01.fact699 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1395 : ¬(T2Space (sp54)) :=
  propLogic47 _ _ _ Shared01.fact707 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1396 : TopologyByExample.DSpace (sp54) :=
  propLogic60 _ _ _ Shared00.fact255 Shared01.fact679 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1397 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic60 _ _ _ Shared00.fact261 Shared01.fact1107 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1398 : TopologyByExample.SoberSpace (sp54) :=
  propLogic60 _ _ _ Shared00.fact251 Shared01.fact687 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1399 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic44 _ _ _ Shared00.fact238 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1400 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic44 _ _ _ Shared00.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1401 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic44 _ _ _ Shared00.fact241 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1402 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic44 _ _ _ Shared00.fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1403 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared00.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1404 : ¬(CompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared00.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1405 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic44 _ _ _ Shared00.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1406 : ¬(PrespectralSpace (sp54)) :=
  propLogic44 _ _ _ Shared00.fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1407 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic47 _ _ _ Shared02.fact760 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1408 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic44 _ _ _ Shared00.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1409 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic47 _ _ _ Shared01.fact711 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1410 : ¬(Finite (sp54)) :=
  propLogic44 _ _ _ Shared00.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1411 : Countable (sp54) :=
  propLogic60 _ _ _ Shared00.fact253 Shared02.fact771 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1412 : FirstCountableTopology (sp54) :=
  propLogic60 _ _ _ fact1265 Shared02.fact775 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1413 : SecondCountableTopology (sp54) :=
  propLogic60 _ _ _ fact1267 Shared02.fact769 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1414 : BaireSpace (sp54) :=
  propLogic60 _ _ _ Shared00.fact243 Shared01.fact666 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1415 : T0Space (sp54) :=
  propLogic60 _ _ _ Shared00.fact260 Shared02.fact789 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1416 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic30 _ _ fact1296 («conditional_rule.open-extension-t-d» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1417 : Nonempty (sp4) := by
  have h3066 : Nonempty TopologyByExample.MetricFan := condition1246
  let : Nonempty TopologyByExample.MetricFan := h3066
  have h3065 : Nonempty (sp4) := inferInstance
  exact h3065
private theorem fact1418 : ¬(T1Space (sp0)) :=
  have _h3067 : Nonempty (sp4) := condition1417
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp4)))
private theorem fact1419 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h3070 : Nonempty (sp4) := condition1417
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp4)))
private theorem fact1420 : ¬(T2Space (sp0)) :=
  have _h3073 : Nonempty (sp4) := condition1417
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp4)))
private theorem fact1421 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic30 _ _ fact1300 («conditional_rule.open-extension-d-space» (X := (sp4)))
private theorem fact1422 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic30 _ _ fact1301 («conditional_rule.open-extension-well-filtered» (X := (sp4)))
private theorem fact1423 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic30 _ _ fact1302 («conditional_rule.open-extension-sober» (X := (sp4)))
private theorem fact1424 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic30 _ _ fact1303 («conditional_rule.open-extension-alexandrov» (X := (sp4)))
private theorem fact1425 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic30 _ _ fact1304 («conditional_rule.open-extension-scott» (X := (sp4)))
private theorem fact1426 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic30 _ _ fact1305 («conditional_rule.open-extension-b-space» (X := (sp4)))
private theorem fact1427 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic30 _ _ fact1306 («conditional_rule.open-extension-c-space» (X := (sp4)))
private theorem fact1428 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic30 _ _ fact1307 («conditional_rule.open-extension-core-compact» (X := (sp4)))
private theorem fact1429 : CompactSpace (sp0) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp4)))
private theorem fact1430 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic30 _ _ fact1309 («conditional_rule.open-extension-locally-compact» (X := (sp4)))
private theorem fact1431 : ¬(PrespectralSpace (sp0)) :=
  propLogic30 _ _ fact1310 («conditional_rule.open-extension-compact-open-basis» (X := (sp4)))
private theorem fact1432 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic30 _ _ fact1311 («conditional_rule.open-extension-coherent» (X := (sp4)))
private theorem fact1433 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic30 _ _ fact1312 («conditional_rule.open-extension-noetherian» (X := (sp4)))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h3102 : Nonempty (sp4) := condition1417
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact1435 : ¬(Finite (sp0)) :=
  propLogic30 _ _ fact1314 («conditional_rule.open-extension-finite» (X := (sp4)))
private theorem fact1436 : Countable (sp0) :=
  propLogic31 _ _ fact1315 («conditional_rule.open-extension-countable» (X := (sp4)))
private theorem fact1437 : FirstCountableTopology (sp0) :=
  propLogic31 _ _ fact1316 («conditional_rule.open-extension-first-countable» (X := (sp4)))
private theorem fact1438 : SecondCountableTopology (sp0) :=
  propLogic31 _ _ fact1317 («conditional_rule.open-extension-second-countable» (X := (sp4)))
private theorem fact1439 : BaireSpace (sp0) :=
  propLogic31 _ _ fact1318 («conditional_rule.open-extension-baire» (X := (sp4)))
private theorem fact1440 : T0Space (sp0) :=
  propLogic31 _ _ fact1319 («conditional_rule.open-extension-t0» (X := (sp4)))
private theorem fact1441 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (sp46)) :=
  propLogic31 _ _ fact1368 («conditional_rule.open-extension-t-d» (X := (sp46)))
private theorem fact1442 : TopologyByExample.TDSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact241 fact1441 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1443 : ¬(T1Space (sp3)) :=
  propLogic44 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1444 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact235 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1445 : ¬(T2Space (sp3)) :=
  propLogic44 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1446 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact232 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1447 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact239 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1448 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1449 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (sp46))) :=
  propLogic30 _ _ fact1375 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact1450 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic47 _ _ _ fact1449 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1451 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic30 _ _ fact1376 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact1452 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic47 _ _ _ fact1451 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1453 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic30 _ _ fact1377 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact1454 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic47 _ _ _ fact1453 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1455 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic30 _ _ fact1378 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact1456 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic47 _ _ _ fact1455 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1457 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic30 _ _ fact1379 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact1458 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic47 _ _ _ fact1457 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1459 : CompactSpace (TopologyByExample.OpenExtension (sp46)) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact1460 : CompactSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact227 fact1459 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1461 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic30 _ _ fact1381 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact1462 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic47 _ _ _ fact1461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1463 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic30 _ _ fact1382 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact1464 : ¬(PrespectralSpace (sp3)) :=
  propLogic47 _ _ _ fact1463 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1465 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic30 _ _ fact1383 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact1466 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic47 _ _ _ fact1465 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1467 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic30 _ _ fact1384 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact1468 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic47 _ _ _ fact1467 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1469 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic44 _ _ _ Shared03.fact245 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1470 : ¬(Finite (sp3)) :=
  propLogic44 _ _ _ Shared03.fact233 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1471 : Countable (TopologyByExample.OpenExtension (sp46)) :=
  propLogic31 _ _ fact1387 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact1472 : Countable (sp3) :=
  propLogic60 _ _ _ Shared03.fact231 fact1471 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1473 : FirstCountableTopology (TopologyByExample.OpenExtension (sp46)) :=
  propLogic31 _ _ fact1388 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact1474 : FirstCountableTopology (sp3) :=
  propLogic60 _ _ _ Shared03.fact234 fact1473 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1475 : SecondCountableTopology (TopologyByExample.OpenExtension (sp46)) :=
  propLogic31 _ _ fact1389 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact1476 : SecondCountableTopology (sp3) :=
  propLogic60 _ _ _ Shared03.fact237 fact1475 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1477 : BaireSpace (TopologyByExample.OpenExtension (sp46)) :=
  propLogic31 _ _ fact1390 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact1478 : BaireSpace (sp3) :=
  propLogic60 _ _ _ Shared03.fact223 fact1477 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1479 : T0Space (TopologyByExample.OpenExtension (sp46)) :=
  propLogic31 _ _ fact1391 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact1480 : T0Space (sp3) :=
  propLogic60 _ _ _ Shared03.fact238 fact1479 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1481 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic30 _ _ fact1344 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1482 : Nonempty (sp20) := by
  have h3200 : Nonempty TopologyByExample.MetricFan := condition1246
  let : Nonempty TopologyByExample.MetricFan := h3200
  have h3199 : Nonempty (sp20) := inferInstance
  exact h3199
private theorem fact1483 : ¬(T1Space (sp10)) :=
  have _h3201 : Nonempty (sp20) := condition1482
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact1484 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h3204 : Nonempty (sp20) := condition1482
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact1485 : ¬(T2Space (sp10)) :=
  have _h3207 : Nonempty (sp20) := condition1482
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact1486 : TopologyByExample.DSpace (sp10) :=
  propLogic31 _ _ fact1348 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact1487 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic31 _ _ fact1349 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact1488 : TopologyByExample.SoberSpace (sp10) :=
  propLogic31 _ _ fact1350 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact1489 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic30 _ _ fact1351 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact1490 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic30 _ _ fact1352 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact1491 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic30 _ _ fact1353 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact1492 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic30 _ _ fact1354 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact1493 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic30 _ _ fact1355 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact1494 : CompactSpace (sp10) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact1495 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic30 _ _ fact1357 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact1496 : ¬(PrespectralSpace (sp10)) :=
  propLogic30 _ _ fact1358 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact1497 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic30 _ _ fact1359 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact1498 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic30 _ _ fact1360 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact1499 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h3236 : Nonempty (sp20) := condition1482
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact1500 : ¬(Finite (sp10)) :=
  propLogic30 _ _ fact1362 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact1501 : Countable (sp10) :=
  propLogic31 _ _ fact1363 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact1502 : FirstCountableTopology (sp10) :=
  propLogic31 _ _ fact1364 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact1503 : SecondCountableTopology (sp10) :=
  propLogic31 _ _ fact1365 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact1504 : BaireSpace (sp10) :=
  propLogic31 _ _ fact1366 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact1505 : T0Space (sp10) :=
  propLogic31 _ _ fact1367 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact1506 : TopologyByExample.TDSpace (sp24) :=
  propLogic31 _ _ fact1392 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1507 : Nonempty (sp54) := by
  have h3254 : Nonempty TopologyByExample.MetricFan := condition1246
  let : Nonempty TopologyByExample.MetricFan := h3254
  have h3253 : Nonempty (sp54) := inferInstance
  exact h3253
private theorem fact1508 : ¬(T1Space (sp24)) :=
  have _h3255 : Nonempty (sp54) := condition1507
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact1509 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3258 : Nonempty (sp54) := condition1507
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact1510 : ¬(T2Space (sp24)) :=
  have _h3261 : Nonempty (sp54) := condition1507
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact1511 : TopologyByExample.DSpace (sp24) :=
  propLogic31 _ _ fact1396 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact1512 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic31 _ _ fact1397 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact1513 : TopologyByExample.SoberSpace (sp24) :=
  propLogic31 _ _ fact1398 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact1514 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic30 _ _ fact1399 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact1515 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic30 _ _ fact1400 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact1516 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic30 _ _ fact1401 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact1517 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic30 _ _ fact1402 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact1518 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic30 _ _ fact1403 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact1519 : CompactSpace (sp24) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact1520 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic30 _ _ fact1405 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact1521 : ¬(PrespectralSpace (sp24)) :=
  propLogic30 _ _ fact1406 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact1522 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic30 _ _ fact1407 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact1523 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic30 _ _ fact1408 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact1524 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3290 : Nonempty (sp54) := condition1507
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1525 : ¬(Finite (sp24)) :=
  propLogic30 _ _ fact1410 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact1526 : Countable (sp24) :=
  propLogic31 _ _ fact1411 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact1527 : FirstCountableTopology (sp24) :=
  propLogic31 _ _ fact1412 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact1528 : SecondCountableTopology (sp24) :=
  propLogic31 _ _ fact1413 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact1529 : BaireSpace (sp24) :=
  propLogic31 _ _ fact1414 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact1530 : T0Space (sp24) :=
  propLogic31 _ _ fact1415 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact1531 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic33 _ _ _ Shared00.fact992 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1532 : ¬(T1Space (sp16)) :=
  propLogic33 _ _ _ Shared00.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1533 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic33 _ _ _ Shared00.fact984 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1534 : ¬(T2Space (sp16)) :=
  propLogic33 _ _ _ Shared00.fact998 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1535 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic33 _ _ _ Shared00.fact976 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1536 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic33 _ _ _ Shared00.fact999 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1537 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic33 _ _ _ Shared00.fact990 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1538 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic37 _ _ _ Shared00.fact238 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1539 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic37 _ _ _ Shared00.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1540 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic37 _ _ _ Shared00.fact241 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1541 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic37 _ _ _ Shared00.fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1542 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic37 _ _ _ Shared00.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1543 : ¬(CompactSpace (sp16)) :=
  propLogic37 _ _ _ Shared00.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1544 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic37 _ _ _ Shared00.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1545 : ¬(PrespectralSpace (sp16)) :=
  propLogic37 _ _ _ Shared00.fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1546 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic59 _ _ _ Shared00.fact247 Shared00.fact971 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1547 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic37 _ _ _ Shared00.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1548 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic33 _ _ _ Shared00.fact1002 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1549 : ¬(Finite (sp16)) :=
  propLogic37 _ _ _ Shared00.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1550 : Countable (sp16) :=
  propLogic59 _ _ _ Shared00.fact253 Shared00.fact974 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1551 : FirstCountableTopology (sp16) :=
  propLogic59 _ _ _ fact1265 Shared00.fact981 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1552 : SecondCountableTopology (sp16) :=
  propLogic59 _ _ _ fact1267 Shared00.fact986 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1553 : BaireSpace (sp16) :=
  propLogic59 _ _ _ Shared00.fact243 Shared00.fact966 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1554 : T0Space (sp16) :=
  propLogic59 _ _ _ Shared00.fact260 Shared00.fact994 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1555 : TopologyByExample.TDSpace (sp50) :=
  propLogic60 _ _ _ Shared00.fact258 Shared03.fact241 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1556 : ¬(T1Space (sp50)) :=
  propLogic47 _ _ _ Shared03.fact242 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1557 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic47 _ _ _ Shared03.fact235 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1558 : ¬(T2Space (sp50)) :=
  propLogic47 _ _ _ Shared03.fact243 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1559 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic47 _ _ _ Shared03.fact232 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1560 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic47 _ _ _ Shared03.fact239 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1561 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic47 _ _ _ Shared03.fact240 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1562 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic44 _ _ _ Shared00.fact238 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1563 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1564 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact241 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1565 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1566 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1567 : ¬(CompactSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1568 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1569 : ¬(PrespectralSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1570 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic60 _ _ _ Shared00.fact247 Shared03.fact226 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1571 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic44 _ _ _ Shared00.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1572 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic47 _ _ _ Shared03.fact245 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1573 : ¬(Finite (sp50)) :=
  propLogic44 _ _ _ Shared00.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1574 : Countable (sp50) :=
  propLogic60 _ _ _ Shared00.fact253 Shared03.fact231 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1575 : FirstCountableTopology (sp50) :=
  propLogic60 _ _ _ fact1265 Shared03.fact234 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1576 : SecondCountableTopology (sp50) :=
  propLogic60 _ _ _ fact1267 Shared03.fact237 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1577 : BaireSpace (sp50) :=
  propLogic60 _ _ _ Shared00.fact243 Shared03.fact223 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1578 : T0Space (sp50) :=
  propLogic60 _ _ _ Shared00.fact260 Shared03.fact238 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1579 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic47 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1580 : ¬(T1Space (sp53)) :=
  propLogic47 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic47 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : ¬(T2Space (sp53)) :=
  propLogic47 _ _ _ Shared03.fact987 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : TopologyByExample.DSpace (sp53) :=
  propLogic60 _ _ _ Shared00.fact255 Shared03.fact423 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic60 _ _ _ Shared00.fact261 Shared03.fact461 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : TopologyByExample.SoberSpace (sp53) :=
  propLogic60 _ _ _ Shared00.fact251 Shared03.fact460 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic44 _ _ _ Shared00.fact238 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic44 _ _ _ Shared00.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic44 _ _ _ Shared00.fact241 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic44 _ _ _ Shared00.fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic44 _ _ _ Shared00.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : ¬(CompactSpace (sp53)) :=
  propLogic44 _ _ _ Shared00.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1592 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic44 _ _ _ Shared00.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1593 : ¬(PrespectralSpace (sp53)) :=
  propLogic44 _ _ _ Shared00.fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1594 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic60 _ _ _ Shared00.fact247 Shared03.fact405 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1595 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic44 _ _ _ Shared00.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1596 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic47 _ _ _ Shared03.fact991 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1597 : ¬(Finite (sp53)) :=
  propLogic44 _ _ _ Shared00.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1598 : Countable (sp53) :=
  propLogic60 _ _ _ Shared00.fact253 Shared03.fact419 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1599 : FirstCountableTopology (sp53) :=
  propLogic60 _ _ _ fact1265 Shared03.fact559 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1600 : SecondCountableTopology (sp53) :=
  propLogic60 _ _ _ fact1267 Shared03.fact558 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1601 : BaireSpace (sp53) :=
  propLogic60 _ _ _ Shared00.fact243 Shared02.fact269 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1602 : T0Space (sp53) :=
  propLogic60 _ _ _ Shared00.fact260 Shared03.fact454 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1603 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic30 _ _ fact1531 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1604 : Nonempty (sp16) := by
  have h3452 : Nonempty TopologyByExample.MetricFan := condition1246
  let : Nonempty TopologyByExample.MetricFan := h3452
  have h3451 : Nonempty (sp16) := inferInstance
  exact h3451
private theorem fact1605 : ¬(T1Space (sp7)) :=
  have _h3453 : Nonempty (sp16) := condition1604
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact1606 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h3456 : Nonempty (sp16) := condition1604
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact1607 : ¬(T2Space (sp7)) :=
  have _h3459 : Nonempty (sp16) := condition1604
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact1608 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic30 _ _ fact1535 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact1609 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic30 _ _ fact1536 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact1610 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic30 _ _ fact1537 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact1611 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic30 _ _ fact1538 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact1612 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic30 _ _ fact1539 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact1613 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic30 _ _ fact1540 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact1614 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic30 _ _ fact1541 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact1615 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic30 _ _ fact1542 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact1616 : CompactSpace (sp7) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact1617 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic30 _ _ fact1544 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact1618 : ¬(PrespectralSpace (sp7)) :=
  propLogic30 _ _ fact1545 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact1619 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic31 _ _ fact1546 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact1620 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic30 _ _ fact1547 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact1621 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h3488 : Nonempty (sp16) := condition1604
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1622 : ¬(Finite (sp7)) :=
  propLogic30 _ _ fact1549 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact1623 : Countable (sp7) :=
  propLogic31 _ _ fact1550 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact1624 : FirstCountableTopology (sp7) :=
  propLogic31 _ _ fact1551 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact1625 : SecondCountableTopology (sp7) :=
  propLogic31 _ _ fact1552 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact1626 : BaireSpace (sp7) :=
  propLogic31 _ _ fact1553 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact1627 : T0Space (sp7) :=
  propLogic31 _ _ fact1554 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact1628 : TopologyByExample.TDSpace (sp21) :=
  propLogic31 _ _ fact1555 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1629 : Nonempty (sp50) := by
  have h3506 : Nonempty TopologyByExample.MetricFan := condition1246
  let : Nonempty TopologyByExample.MetricFan := h3506
  have h3505 : Nonempty (sp50) := inferInstance
  exact h3505
private theorem fact1630 : ¬(T1Space (sp21)) :=
  have _h3507 : Nonempty (sp50) := condition1629
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact1631 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h3510 : Nonempty (sp50) := condition1629
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact1632 : ¬(T2Space (sp21)) :=
  have _h3513 : Nonempty (sp50) := condition1629
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact1633 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic30 _ _ fact1559 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact1634 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic30 _ _ fact1560 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact1635 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic30 _ _ fact1561 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact1636 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic30 _ _ fact1562 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact1637 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic30 _ _ fact1563 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact1638 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic30 _ _ fact1564 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact1639 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic30 _ _ fact1565 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact1640 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic30 _ _ fact1566 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact1641 : CompactSpace (sp21) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact1642 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic30 _ _ fact1568 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact1643 : ¬(PrespectralSpace (sp21)) :=
  propLogic30 _ _ fact1569 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact1644 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic31 _ _ fact1570 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact1645 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic30 _ _ fact1571 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact1646 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h3542 : Nonempty (sp50) := condition1629
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1647 : ¬(Finite (sp21)) :=
  propLogic30 _ _ fact1573 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact1648 : Countable (sp21) :=
  propLogic31 _ _ fact1574 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact1649 : FirstCountableTopology (sp21) :=
  propLogic31 _ _ fact1575 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact1650 : SecondCountableTopology (sp21) :=
  propLogic31 _ _ fact1576 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact1651 : BaireSpace (sp21) :=
  propLogic31 _ _ fact1577 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact1652 : T0Space (sp21) :=
  propLogic31 _ _ fact1578 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact1653 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic30 _ _ fact1579 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1654 : Nonempty (sp53) := by
  have h3560 : Nonempty TopologyByExample.MetricFan := condition1246
  let : Nonempty TopologyByExample.MetricFan := h3560
  have h3559 : Nonempty (sp53) := inferInstance
  exact h3559
private theorem fact1655 : ¬(T1Space (sp23)) :=
  have _h3561 : Nonempty (sp53) := condition1654
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1656 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h3564 : Nonempty (sp53) := condition1654
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1657 : ¬(T2Space (sp23)) :=
  have _h3567 : Nonempty (sp53) := condition1654
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1658 : TopologyByExample.DSpace (sp23) :=
  propLogic31 _ _ fact1583 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1659 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic31 _ _ fact1584 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1660 : TopologyByExample.SoberSpace (sp23) :=
  propLogic31 _ _ fact1585 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1661 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic30 _ _ fact1586 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1662 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic30 _ _ fact1587 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1663 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic30 _ _ fact1588 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1664 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic30 _ _ fact1589 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1665 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic30 _ _ fact1590 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1666 : CompactSpace (sp23) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1667 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic30 _ _ fact1592 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1668 : ¬(PrespectralSpace (sp23)) :=
  propLogic30 _ _ fact1593 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1669 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic31 _ _ fact1594 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1670 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic30 _ _ fact1595 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1671 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3596 : Nonempty (sp53) := condition1654
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1672 : ¬(Finite (sp23)) :=
  propLogic30 _ _ fact1597 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1673 : Countable (sp23) :=
  propLogic31 _ _ fact1598 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1674 : FirstCountableTopology (sp23) :=
  propLogic31 _ _ fact1599 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1675 : SecondCountableTopology (sp23) :=
  propLogic31 _ _ fact1600 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1676 : BaireSpace (sp23) :=
  propLogic31 _ _ fact1601 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1677 : T0Space (sp23) :=
  propLogic31 _ _ fact1602 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1678 : TopologyByExample.TDSpace (sp61) :=
  propLogic31 _ _ Shared00.fact258 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MetricFan)))
private theorem fact1679 : ¬(T1Space (sp61)) :=
  have _h3613 : Nonempty TopologyByExample.MetricFan := condition1246
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact1680 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h3616 : Nonempty TopologyByExample.MetricFan := condition1246
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1681 : ¬(T2Space (sp61)) :=
  have _h3619 : Nonempty TopologyByExample.MetricFan := condition1246
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact1682 : TopologyByExample.DSpace (sp61) :=
  propLogic31 _ _ Shared00.fact255 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1683 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic31 _ _ Shared00.fact261 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MetricFan)))
private theorem fact1684 : TopologyByExample.SoberSpace (sp61) :=
  propLogic31 _ _ Shared00.fact251 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MetricFan)))
private theorem fact1685 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic30 _ _ Shared00.fact238 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MetricFan)))
private theorem fact1686 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic30 _ _ Shared00.fact259 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MetricFan)))
private theorem fact1687 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic30 _ _ Shared00.fact241 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1688 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic30 _ _ Shared00.fact240 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1689 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic30 _ _ Shared00.fact252 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1690 : CompactSpace (sp61) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1691 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic30 _ _ Shared00.fact237 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1692 : ¬(PrespectralSpace (sp61)) :=
  propLogic30 _ _ Shared00.fact250 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MetricFan)))
private theorem fact1693 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic31 _ _ Shared00.fact247 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MetricFan)))
private theorem fact1694 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic30 _ _ Shared00.fact257 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MetricFan)))
private theorem fact1695 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h3648 : Nonempty TopologyByExample.MetricFan := condition1246
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1696 : ¬(Finite (sp61)) :=
  propLogic30 _ _ Shared00.fact256 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MetricFan)))
private theorem fact1697 : Countable (sp61) :=
  propLogic31 _ _ Shared00.fact253 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1698 : FirstCountableTopology (sp61) :=
  propLogic31 _ _ fact1265 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1699 : SecondCountableTopology (sp61) :=
  propLogic31 _ _ fact1267 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1700 : BaireSpace (sp61) :=
  propLogic31 _ _ Shared00.fact243 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact1701 : T0Space (sp61) :=
  propLogic31 _ _ Shared00.fact260 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact1702 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic61 _ _ _ Shared00.fact242 Shared00.fact244 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
-- 00000000000000000000000: sum(misra-e0, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact23, realises0⟩
-- 10001000000000000000000: sum(misra-e0, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (17 : Nat).testBit i.val) :=
  Core.mk_realises 17 (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact47, realises3⟩
-- 11001000000000000000000: sum(misra-e0, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (19 : Nat).testBit i.val) :=
  Core.mk_realises 19 (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (19 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact71, realises4⟩
-- 00000000000010000000000: open-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact72, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4096 : Nat).testBit i.val) :=
  Core.mk_realises 4096 (dec_false fact72) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact97, realises14⟩
-- 00000000000000010000000: sum(misra-e0, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (32768 : Nat).testBit i.val) :=
  Core.mk_realises 32768 (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact121, realises59⟩
-- 10000000000000010000000: sum(misra-e0, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (32769 : Nat).testBit i.val) :=
  Core.mk_realises 32769 (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact145, realises60⟩
-- 10001000000000010000000: sum(misra-e0, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (32785 : Nat).testBit i.val) :=
  Core.mk_realises 32785 (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32785 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact169, realises62⟩
-- 11001000000000010000000: sum(misra-e0, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) := ⟨fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (32787 : Nat).testBit i.val) :=
  Core.mk_realises 32787 (dec_true fact170) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32787 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)), inferInstance, fact193, realises63⟩
-- 00000000000010010000000: open-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact194, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (36864 : Nat).testBit i.val) :=
  Core.mk_realises 36864 (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact218, realises76⟩
-- 10001000000010010000000: open-extension(sum(misra-e0, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) := ⟨fact219, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (36881 : Nat).testBit i.val) :=
  Core.mk_realises 36881 (dec_true fact219) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36881 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))), inferInstance, fact243, realises79⟩
-- 00000000000101000000100: sum(long-ray, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  Core.mk_realises 1058816 (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact267, realises227⟩
-- 10000000000101000000100: sum(long-ray, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  Core.mk_realises 1058817 (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact291, realises228⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact292, fact293, fact294, fact295, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact316, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact340, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact341, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact341) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact366, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_false fact379) (dec_true fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact390, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact414, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact438, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_false fact451) (dec_true fact452) (dec_false fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact462, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact463, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact463) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_true fact476) (dec_true fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact487, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact488, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact488) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_true fact500) (dec_true fact501) (dec_true fact502) (dec_false fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact512, realises290⟩
-- 00000000000000000000001: closed-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness499 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises499 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow499 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact536, realises499⟩
-- 10000000000000000000001: sum(misra-e0, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness500 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises500 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  Core.mk_realises 4194305 (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow500 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact560, realises500⟩
-- 10001000000000000000001: sum(misra-e0, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness502 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises502 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  Core.mk_realises 4194321 (dec_true fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow502 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact584, realises502⟩
-- 11001000000000000000001: sum(misra-e0, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness503 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises503 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  Core.mk_realises 4194323 (dec_true fact585) (dec_true fact586) (dec_false fact587) (dec_false fact588) (dec_true fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow503 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact608, realises503⟩
-- 10001110000000000000001: product(misra-e0, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness508 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact609, fact611, fact612, fact613, fact614, fact616, fact615, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises508 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  Core.mk_realises 4194417 (dec_true fact609) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_true fact616) (dec_true fact615) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow508 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact633, realises508⟩
-- 11001110000000000000001: product(misra-e0, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness509 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact634, fact635, fact637, fact638, fact639, fact641, fact640, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises509 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  Core.mk_realises 4194419 (dec_true fact634) (dec_true fact635) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_true fact641) (dec_true fact640) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow509 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact658, realises509⟩
-- 00000000000010000000001: closed-extension(open-extension(sum(misra-e0, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness513 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact659, fact661, fact663, fact667, fact660, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact662, fact678, fact685, fact686, fact687, fact683, fact688, fact689⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises513 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  Core.mk_realises 4198400 (dec_false fact659) (dec_false fact661) (dec_false fact663) (dec_false fact667) (dec_false fact660) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact662) (dec_false fact678) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact683) (dec_false fact688) (dec_true fact689)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow513 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact690, realises513⟩
-- 10001110000010000000001: open-extension(product(misra-e0, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness521 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact691, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises521 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  Core.mk_realises 4198513 (dec_true fact691) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow521 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact715, realises521⟩
-- 00000000000000010000001: closed-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness578 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises578 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  Core.mk_realises 4227072 (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow578 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact739, realises578⟩
-- 10000000000000010000001: sum(misra-e0, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness579 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises579 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  Core.mk_realises 4227073 (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow579 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact763, realises579⟩
-- 10001000000000010000001: sum(misra-e0, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness581 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises581 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  Core.mk_realises 4227089 (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow581 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact787, realises581⟩
-- 11001000000000010000001: sum(misra-e0, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness582 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) := ⟨fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises582 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  Core.mk_realises 4227091 (dec_true fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow582 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)), inferInstance, fact811, realises582⟩
-- 10001110000000010000001: closed-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness588 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) := ⟨fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises588 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  Core.mk_realises 4227185 (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_true fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow588 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)), inferInstance, fact835, realises588⟩
-- 11111110000000010000001: misra-e0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness591 : (TopologyByExample.TDSpace TopologyByExample.MisraE0) ∧ (T1Space TopologyByExample.MisraE0) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraE0) ∧ (T2Space TopologyByExample.MisraE0) ∧ (TopologyByExample.DSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraE0) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0)) ∧ (¬(CompactSpace TopologyByExample.MisraE0)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraE0)) ∧ (¬(PrespectralSpace TopologyByExample.MisraE0)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraE0) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraE0)) ∧ (¬(Finite TopologyByExample.MisraE0)) ∧ (¬(Countable TopologyByExample.MisraE0)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraE0)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraE0)) ∧ (BaireSpace TopologyByExample.MisraE0) := ⟨Shared02.fact238, Shared02.fact224, Shared02.fact229, Shared02.fact223, Shared02.fact251, Shared02.fact259, Shared02.fact243, Shared02.fact228, Shared02.fact257, Shared02.fact236, Shared02.fact239, Shared02.fact247, Shared02.fact242, Shared02.fact246, Shared02.fact235, Shared02.fact240, Shared02.fact256, Shared02.fact234, Shared02.fact253, Shared02.fact250, Shared02.fact255, Shared02.fact258, Shared02.fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises591 : Core.studyRow (TopologyByExample.MisraE0) = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  Core.mk_realises 4227199 (dec_true Shared02.fact238) (dec_true Shared02.fact224) (dec_true Shared02.fact229) (dec_true Shared02.fact223) (dec_true Shared02.fact251) (dec_true Shared02.fact259) (dec_true Shared02.fact243) (dec_false Shared02.fact228) (dec_false Shared02.fact257) (dec_false Shared02.fact236) (dec_false Shared02.fact239) (dec_false Shared02.fact247) (dec_false Shared02.fact242) (dec_false Shared02.fact246) (dec_false Shared02.fact235) (dec_true Shared02.fact240) (dec_false Shared02.fact256) (dec_false Shared02.fact234) (dec_false Shared02.fact253) (dec_false Shared02.fact250) (dec_false Shared02.fact255) (dec_false Shared02.fact258) (dec_true Shared02.fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow591 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraE0), inferInstance, Shared02.fact231, realises591⟩
-- 00000000000010010000001: closed-extension(open-extension(sum(misra-e0, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness595 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact836, fact838, fact840, fact844, fact837, fact839, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact862, fact863, fact864, fact860, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises595 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  Core.mk_realises 4231168 (dec_false fact836) (dec_false fact838) (dec_false fact840) (dec_false fact844) (dec_false fact837) (dec_false fact839) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854) (dec_false fact855) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact860) (dec_false fact865) (dec_true fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow595 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact867, realises595⟩
-- 10001000000010010000001: open-extension(sum(misra-e0, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness598 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) := ⟨fact868, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises598 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  Core.mk_realises 4231185 (dec_true fact868) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow598 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))), inferInstance, fact892, realises598⟩
-- 10001110000010010000001: open-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness603 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) := ⟨fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises603 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  Core.mk_realises 4231281 (dec_true fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow603 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraE0)), inferInstance, fact916, realises603⟩
-- 11001110000000010001001: sum(metric-fan, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness711 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises711 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  Core.mk_realises 4751475 (dec_true fact917) (dec_true fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_true fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow711 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact940, realises711⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact952) (dec_false fact953) (dec_true fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_false fact962) (dec_true fact963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact964, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact965, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact965) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_true fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_false fact978) (dec_true fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact986) (dec_false fact987) (dec_true fact988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact989, realises759⟩
-- 00001110000101000000101: sum(long-ray, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness760 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact990, fact991, fact992, fact993, fact994, fact996, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1017⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises760 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  Core.mk_realises 5253232 (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_true fact996) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_false fact1013) (dec_true fact1017)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow760 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1018, realises760⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1019, fact1020, fact1021, fact1022, fact1023, fact1025, fact1024, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1023) (dec_true fact1025) (dec_true fact1024) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_true fact1041)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1042, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1043, fact1045, fact1047, fact1051, fact1044, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1046, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1043) (dec_false fact1045) (dec_false fact1047) (dec_false fact1051) (dec_false fact1044) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_true fact1059) (dec_true fact1060) (dec_false fact1061) (dec_false fact1046) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_false fact1067) (dec_true fact1068)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1069, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_true fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_true fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1093, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1094, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1094) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_false fact1116) (dec_true fact1117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1118, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_false fact1140) (dec_true fact1141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1142, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_true fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_true fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_true fact1165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1166, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_true fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_true fact1189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1190, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact166, Shared03.fact154, Shared03.fact159, Shared03.fact153, fact296, fact995, fact997, Shared03.fact158, Shared03.fact180, Shared03.fact165, Shared03.fact167, Shared03.fact173, Shared03.fact169, Shared03.fact172, Shared03.fact164, Shared03.fact168, Shared03.fact179, Shared03.fact163, Shared03.fact177, Shared03.fact176, Shared03.fact178, Shared03.fact181, fact1016⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact166) (dec_true Shared03.fact154) (dec_true Shared03.fact159) (dec_true Shared03.fact153) (dec_true fact296) (dec_true fact995) (dec_true fact997) (dec_false Shared03.fact158) (dec_false Shared03.fact180) (dec_false Shared03.fact165) (dec_false Shared03.fact167) (dec_true Shared03.fact173) (dec_false Shared03.fact169) (dec_true Shared03.fact172) (dec_false Shared03.fact164) (dec_true Shared03.fact168) (dec_false Shared03.fact179) (dec_false Shared03.fact163) (dec_false Shared03.fact177) (dec_false Shared03.fact176) (dec_true Shared03.fact178) (dec_false Shared03.fact181) (dec_true fact1016)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact182, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_true fact1196) (dec_true fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_true fact1203) (dec_true fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_true fact1213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1214, realises842⟩
-- 11111110000000010100101: michael-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness884 : (TopologyByExample.TDSpace TopologyByExample.MichaelLine) ∧ (T1Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.KCSpace TopologyByExample.MichaelLine) ∧ (T2Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.DSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.MichaelLine) ∧ (¬(AlexandrovDiscrete TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(CompactSpace TopologyByExample.MichaelLine)) ∧ (¬(LocallyCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(PrespectralSpace TopologyByExample.MichaelLine)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MichaelLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine)) ∧ (ZeroDimensionalSpace TopologyByExample.MichaelLine) ∧ (¬(Finite TopologyByExample.MichaelLine)) ∧ (¬(Countable TopologyByExample.MichaelLine)) ∧ (FirstCountableTopology TopologyByExample.MichaelLine) ∧ (¬(SecondCountableTopology TopologyByExample.MichaelLine)) ∧ (BaireSpace TopologyByExample.MichaelLine) := ⟨fact1218, fact1217, fact1219, fact1216, fact1220, fact1221, fact1222, fact1225, fact1226, fact1228, fact1227, fact1229, fact1230, fact1224, fact1231, fact1232, fact1233, fact1234, fact1236, fact1239, fact1240, fact1241, fact1242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises884 : Core.studyRow (TopologyByExample.MichaelLine) = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  Core.mk_realises 5406847 (dec_true fact1218) (dec_true fact1217) (dec_true fact1219) (dec_true fact1216) (dec_true fact1220) (dec_true fact1221) (dec_true fact1222) (dec_false fact1225) (dec_false fact1226) (dec_false fact1228) (dec_false fact1227) (dec_false fact1229) (dec_false fact1230) (dec_false fact1224) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1236) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_true fact1242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow884 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MichaelLine), inferInstance, fact1243, realises884⟩
-- 11001110000000000000111: product(metric-fan, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness894 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1244, fact1245, fact1247, fact1248, fact1249, fact1251, fact1250, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1266, fact1268, fact1269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises894 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  Core.mk_realises 7340147 (dec_true fact1244) (dec_true fact1245) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_true fact1251) (dec_true fact1250) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1266) (dec_true fact1268) (dec_true fact1269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow894 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1270, realises894⟩
-- 10001110000010000000111: open-extension(product(metric-fan, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness901 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1271, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises901 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  Core.mk_realises 7344241 (dec_true fact1271) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_true fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_true fact1293) (dec_true fact1294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow901 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1295, realises901⟩
-- 00000000000000000001111: sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1015 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1015 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  Core.mk_realises 7864320 (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_true fact1316) (dec_true fact1317) (dec_true fact1318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1015 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1319, realises1015⟩
-- 10000000000000000001111: sum(metric-fan, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1016 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1016 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  Core.mk_realises 7864321 (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_true fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1016 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1343, realises1016⟩
-- 00001110000000000001111: sum(metric-fan, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1019 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1019 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  Core.mk_realises 7864432 (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1363) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1019 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1367, realises1019⟩
-- 10001110000000000001111: product(metric-fan, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1020 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1368, fact1369, fact1370, fact1371, fact1372, fact1374, fact1373, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1020 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  Core.mk_realises 7864433 (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_true fact1372) (dec_true fact1374) (dec_true fact1373) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1387) (dec_true fact1388) (dec_true fact1389) (dec_true fact1390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1020 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1391, realises1020⟩
-- 11001110000000000001111: sum(metric-fan, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1021 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1021 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  Core.mk_realises 7864435 (dec_true fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1021 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1415, realises1021⟩
-- 00000000000010000001111: open-extension(sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1022 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1416, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1022 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  Core.mk_realises 7868416 (dec_false fact1416) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1022 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1440, realises1022⟩
-- 10000000000010000001111: sum(nat-two-tops-alexandrov, open-extension(product(metric-fan, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1023 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1450, fact1452, fact1454, fact1456, fact1458, fact1460, fact1462, fact1464, fact1466, fact1468, fact1469, fact1470, fact1472, fact1474, fact1476, fact1478⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1023 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  Core.mk_realises 7868417 (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1450) (dec_false fact1452) (dec_false fact1454) (dec_false fact1456) (dec_false fact1458) (dec_true fact1460) (dec_false fact1462) (dec_false fact1464) (dec_false fact1466) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact1472) (dec_true fact1474) (dec_true fact1476) (dec_true fact1478)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1023 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1480, realises1023⟩
-- 00001110000010000001111: open-extension(sum(metric-fan, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1026 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1481, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1026 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  Core.mk_realises 7868528 (dec_false fact1481) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_true fact1502) (dec_true fact1503) (dec_true fact1504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1026 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1505, realises1026⟩
-- 10001110000010000001111: open-extension(sum(metric-fan, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1027 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1506, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1027 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  Core.mk_realises 7868529 (dec_true fact1506) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_true fact1527) (dec_true fact1528) (dec_true fact1529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1027 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1530, realises1027⟩
-- 00000000000000010001111: sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1058 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1058 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  Core.mk_realises 7897088 (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1058 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1554, realises1058⟩
-- 10000000000000010001111: sum(metric-fan, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1059 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1059 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  Core.mk_realises 7897089 (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1059 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1578, realises1059⟩
-- 00001110000000010001111: sum(metric-fan, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1062 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1062 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  Core.mk_realises 7897200 (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1062 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1602, realises1062⟩
-- 00000000000010010001111: open-extension(sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1065 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1603, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1065 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  Core.mk_realises 7901184 (dec_false fact1603) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_true fact1626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1065 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1627, realises1065⟩
-- 10000000000010010001111: open-extension(sum(metric-fan, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1066 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1628, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1066 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  Core.mk_realises 7901185 (dec_true fact1628) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_true fact1649) (dec_true fact1650) (dec_true fact1651)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1066 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1652, realises1066⟩
-- 00001110000010010001111: open-extension(sum(metric-fan, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1069 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1653, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1069 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  Core.mk_realises 7901296 (dec_false fact1653) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1069 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1677, realises1069⟩
-- 10001110000010010001111: open-extension(metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1070 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) := ⟨fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1070 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)) = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  Core.mk_realises 7901297 (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_true fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1070 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MetricFan)), inferInstance, fact1701, realises1070⟩
-- 11111110000000010101111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1111 : (TopologyByExample.TDSpace TopologyByExample.MetricFan) ∧ (T1Space TopologyByExample.MetricFan) ∧ (TopologyByExample.KCSpace TopologyByExample.MetricFan) ∧ (T2Space TopologyByExample.MetricFan) ∧ (TopologyByExample.DSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.SoberSpace TopologyByExample.MetricFan) ∧ (¬(AlexandrovDiscrete TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (¬(PrespectralSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MetricFan) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan)) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (¬(Finite TopologyByExample.MetricFan)) ∧ (Countable TopologyByExample.MetricFan) ∧ (FirstCountableTopology TopologyByExample.MetricFan) ∧ (SecondCountableTopology TopologyByExample.MetricFan) ∧ (BaireSpace TopologyByExample.MetricFan) := ⟨Shared00.fact258, Shared00.fact254, Shared00.fact246, Shared00.fact245, Shared00.fact255, Shared00.fact261, Shared00.fact251, Shared00.fact238, Shared00.fact259, Shared00.fact241, Shared00.fact240, Shared00.fact252, Shared00.fact249, Shared00.fact237, Shared00.fact250, Shared00.fact247, Shared00.fact257, fact1702, Shared00.fact256, Shared00.fact253, fact1265, fact1267, Shared00.fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1111 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  Core.mk_realises 8028287 (dec_true Shared00.fact258) (dec_true Shared00.fact254) (dec_true Shared00.fact246) (dec_true Shared00.fact245) (dec_true Shared00.fact255) (dec_true Shared00.fact261) (dec_true Shared00.fact251) (dec_false Shared00.fact238) (dec_false Shared00.fact259) (dec_false Shared00.fact241) (dec_false Shared00.fact240) (dec_false Shared00.fact252) (dec_false Shared00.fact249) (dec_false Shared00.fact237) (dec_false Shared00.fact250) (dec_true Shared00.fact247) (dec_false Shared00.fact257) (dec_true fact1702) (dec_false Shared00.fact256) (dec_true Shared00.fact253) (dec_true fact1265) (dec_true fact1267) (dec_true Shared00.fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, Shared00.fact260, realises1111⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
