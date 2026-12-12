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
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp19 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp24 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp25 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp26 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp27 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp37 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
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
private theorem fact0 : TopologyByExample.TDSpace (sp25) :=
  propLogic93 _ _ _ Shared02.fact257 Shared00.fact702 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1 : ¬(T1Space (sp25)) :=
  propLogic94 _ _ _ Shared00.fact706 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic94 _ _ _ Shared00.fact693 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact3 : ¬(T2Space (sp25)) :=
  propLogic94 _ _ _ Shared00.fact708 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp25) :=
  propLogic93 _ _ _ Shared02.fact270 Shared00.fact684 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic94 _ _ _ Shared00.fact709 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic94 _ _ _ Shared00.fact701 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic95 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic95 _ _ _ Shared02.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic95 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic95 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic95 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact12 : ¬(CompactSpace (sp25)) :=
  propLogic95 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic95 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp25)) :=
  propLogic95 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic94 _ _ _ Shared00.fact673 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic95 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic95 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact18 : ¬(Finite (sp25)) :=
  propLogic95 _ _ _ Shared02.fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact19 : ¬(Countable (sp25)) :=
  propLogic95 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp25)) :=
  propLogic95 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp25)) :=
  propLogic95 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact22 : ¬(BaireSpace (sp25)) :=
  propLogic94 _ _ _ Shared00.fact671 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact23 : T0Space (sp25) :=
  propLogic93 _ _ _ Shared02.fact250 Shared00.fact704 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp34) :=
  propLogic93 _ _ _ Shared02.fact257 Shared03.fact271 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : T1Space (sp34) :=
  propLogic93 _ _ _ Shared02.fact243 Shared03.fact487 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic94 _ _ _ Shared03.fact485 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp34)) :=
  propLogic94 _ _ _ Shared03.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp34) :=
  propLogic93 _ _ _ Shared02.fact270 Shared03.fact244 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic94 _ _ _ Shared03.fact279 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic94 _ _ _ Shared03.fact267 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic95 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic95 _ _ _ Shared02.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic95 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic95 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic95 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : ¬(CompactSpace (sp34)) :=
  propLogic95 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic95 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp34)) :=
  propLogic95 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic94 _ _ _ Shared03.fact237 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic95 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic95 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp34)) :=
  propLogic95 _ _ _ Shared02.fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp34)) :=
  propLogic95 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp34)) :=
  propLogic95 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp34)) :=
  propLogic95 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp34)) :=
  propLogic94 _ _ _ Shared03.fact232 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp34) :=
  propLogic93 _ _ _ Shared02.fact250 Shared03.fact275 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1089 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty TopologyByExample.MisraE0 := by
  have h101 : Nonempty TopologyByExample.MisraE0 := inferInstance
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h102 : Nonempty TopologyByExample.MisraE0 := condition49
  let : Nonempty TopologyByExample.MisraE0 := h102
  have h100 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h100
private theorem fact51 : ¬(T1Space (sp9)) :=
  have _h103 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition50
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact52 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h106 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition50
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact53 : ¬(T2Space (sp9)) :=
  have _h109 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition50
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact54 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1074 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact55 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1091 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact56 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1088 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact57 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic43 _ _ Shared00.fact1045 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact58 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1085 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact59 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1054 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact60 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1058 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact61 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1069 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact62 : CompactSpace (sp9) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact63 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1081 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact64 : ¬(PrespectralSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1063 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact65 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1059 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact66 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1083 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact67 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h138 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition50
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact68 : ¬(Finite (sp9)) :=
  propLogic43 _ _ Shared00.fact1077 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact69 : ¬(Countable (sp9)) :=
  propLogic43 _ _ Shared00.fact1073 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact70 : ¬(FirstCountableTopology (sp9)) :=
  propLogic43 _ _ Shared00.fact1080 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact71 : ¬(SecondCountableTopology (sp9)) :=
  propLogic43 _ _ Shared00.fact1087 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact72 : ¬(BaireSpace (sp9)) :=
  propLogic43 _ _ Shared00.fact1055 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact73 : T0Space (sp9) :=
  propLogic44 _ _ Shared00.fact1090 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact74 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact75 : ¬(T1Space (sp57)) :=
  propLogic46 _ _ _ Shared02.fact799 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact76 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact794 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact77 : ¬(T2Space (sp57)) :=
  propLogic46 _ _ _ Shared02.fact800 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact78 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact790 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact79 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact793 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact80 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact797 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact81 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic48 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact82 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact83 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact84 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact85 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact86 : ¬(CompactSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact87 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact88 : ¬(PrespectralSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact89 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic47 _ _ _ Shared02.fact259 Shared02.fact786 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact90 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic48 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact92 : ¬(Finite (sp57)) :=
  propLogic48 _ _ _ Shared02.fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact93 : ¬(Countable (sp57)) :=
  propLogic48 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact94 : ¬(FirstCountableTopology (sp57)) :=
  propLogic48 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact95 : ¬(SecondCountableTopology (sp57)) :=
  propLogic48 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact96 : ¬(BaireSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact784 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact97 : T0Space (sp57) :=
  propLogic47 _ _ _ Shared02.fact250 Shared02.fact778 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact98 : TopologyByExample.TDSpace (sp58) :=
  propLogic47 _ _ _ Shared02.fact257 Shared03.fact699 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact99 : ¬(T1Space (sp58)) :=
  propLogic46 _ _ _ Shared03.fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact100 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic46 _ _ _ Shared03.fact688 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact101 : ¬(T2Space (sp58)) :=
  propLogic46 _ _ _ Shared03.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact102 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic46 _ _ _ Shared03.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact103 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic46 _ _ _ Shared03.fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact104 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic46 _ _ _ Shared03.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact105 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic48 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact106 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact107 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact108 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact109 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact110 : ¬(CompactSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact111 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact112 : ¬(PrespectralSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact113 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic47 _ _ _ Shared02.fact259 Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact114 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact115 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact116 : ¬(Finite (sp58)) :=
  propLogic48 _ _ _ Shared02.fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact117 : ¬(Countable (sp58)) :=
  propLogic48 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact118 : ¬(FirstCountableTopology (sp58)) :=
  propLogic48 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact119 : ¬(SecondCountableTopology (sp58)) :=
  propLogic48 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact120 : ¬(BaireSpace (sp58)) :=
  propLogic46 _ _ _ Shared03.fact659 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact121 : T0Space (sp58) :=
  propLogic47 _ _ _ Shared02.fact250 Shared03.fact695 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact122 : TopologyByExample.TDSpace (sp40) :=
  propLogic47 _ _ _ Shared02.fact257 Shared01.fact232 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact123 : ¬(T1Space (sp40)) :=
  propLogic46 _ _ _ Shared01.fact234 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact227 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact125 : ¬(T2Space (sp40)) :=
  propLogic46 _ _ _ Shared01.fact235 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact126 : TopologyByExample.DSpace (sp40) :=
  propLogic47 _ _ _ Shared02.fact270 Shared01.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact127 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact236 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact128 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact231 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact129 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic48 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact130 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic48 _ _ _ Shared02.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact131 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic48 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact132 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic48 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact133 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic48 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact134 : ¬(CompactSpace (sp40)) :=
  propLogic48 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact135 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic48 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact136 : ¬(PrespectralSpace (sp40)) :=
  propLogic48 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact137 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic47 _ _ _ Shared02.fact259 Shared01.fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic48 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic48 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact140 : ¬(Finite (sp40)) :=
  propLogic48 _ _ _ Shared02.fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact141 : ¬(Countable (sp40)) :=
  propLogic48 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact142 : ¬(FirstCountableTopology (sp40)) :=
  propLogic48 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact143 : ¬(SecondCountableTopology (sp40)) :=
  propLogic48 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact144 : ¬(BaireSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact218 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact145 : T0Space (sp40) :=
  propLogic47 _ _ _ Shared02.fact250 Shared01.fact233 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact146 : TopologyByExample.TDSpace (sp65) :=
  propLogic76 _ _ _ Shared02.fact257 Shared03.fact269 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact147 : T1Space (sp65) :=
  propLogic76 _ _ _ Shared02.fact243 Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact148 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic68 _ _ _ Shared02.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact149 : ¬(T2Space (sp65)) :=
  propLogic68 _ _ _ Shared02.fact678 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact150 : TopologyByExample.DSpace (sp65) :=
  propLogic76 _ _ _ Shared02.fact270 Shared03.fact242 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact151 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic68 _ _ _ Shared03.fact265 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact152 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic68 _ _ _ Shared03.fact266 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact153 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic68 _ _ _ Shared02.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact154 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic68 _ _ _ Shared02.fact641 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact155 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic68 _ _ _ Shared02.fact616 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact156 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic68 _ _ _ Shared02.fact615 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact157 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic67 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact158 : ¬(CompactSpace (sp65)) :=
  propLogic67 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact159 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic67 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact160 : ¬(PrespectralSpace (sp65)) :=
  propLogic67 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact161 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic76 _ _ _ Shared02.fact259 Shared01.fact109 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact162 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic67 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic68 _ _ _ Shared02.fact682 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact164 : ¬(Finite (sp65)) :=
  propLogic68 _ _ _ Shared02.fact664 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact165 : ¬(Countable (sp65)) :=
  propLogic67 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact166 : ¬(FirstCountableTopology (sp65)) :=
  propLogic67 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact167 : ¬(SecondCountableTopology (sp65)) :=
  propLogic67 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact168 : ¬(BaireSpace (sp65)) :=
  propLogic68 _ _ _ Shared03.fact231 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact169 : T0Space (sp65) :=
  propLogic76 _ _ _ Shared02.fact250 Shared03.fact273 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact170 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic43 _ _ fact74 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition171 : Nonempty (sp57) := by
  have h348 : Nonempty TopologyByExample.MisraE0 := condition49
  let : Nonempty TopologyByExample.MisraE0 := h348
  have h347 : Nonempty (sp57) := inferInstance
  exact h347
private theorem fact172 : ¬(T1Space (sp31)) :=
  have _h349 : Nonempty (sp57) := condition171
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact173 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h352 : Nonempty (sp57) := condition171
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact174 : ¬(T2Space (sp31)) :=
  have _h355 : Nonempty (sp57) := condition171
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact175 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic43 _ _ fact78 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact176 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic43 _ _ fact79 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact177 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic43 _ _ fact80 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact178 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic43 _ _ fact81 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact179 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic43 _ _ fact82 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact180 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic43 _ _ fact83 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact181 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic43 _ _ fact84 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact182 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic43 _ _ fact85 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact183 : CompactSpace (sp31) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact184 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic43 _ _ fact87 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact185 : ¬(PrespectralSpace (sp31)) :=
  propLogic43 _ _ fact88 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact186 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic44 _ _ fact89 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact187 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic43 _ _ fact90 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact188 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h384 : Nonempty (sp57) := condition171
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact189 : ¬(Finite (sp31)) :=
  propLogic43 _ _ fact92 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact190 : ¬(Countable (sp31)) :=
  propLogic43 _ _ fact93 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact191 : ¬(FirstCountableTopology (sp31)) :=
  propLogic43 _ _ fact94 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact192 : ¬(SecondCountableTopology (sp31)) :=
  propLogic43 _ _ fact95 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact193 : ¬(BaireSpace (sp31)) :=
  propLogic43 _ _ fact96 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact194 : T0Space (sp31) :=
  propLogic44 _ _ fact97 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact195 : TopologyByExample.TDSpace (sp43) :=
  propLogic44 _ _ fact146 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition196 : Nonempty (sp65) := by
  have h402 : Nonempty TopologyByExample.MisraE0 := condition49
  let : Nonempty TopologyByExample.MisraE0 := h402
  have h401 : Nonempty (sp65) := inferInstance
  exact h401
private theorem fact197 : ¬(T1Space (sp43)) :=
  have _h403 : Nonempty (sp65) := condition196
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact198 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h406 : Nonempty (sp65) := condition196
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact199 : ¬(T2Space (sp43)) :=
  have _h409 : Nonempty (sp65) := condition196
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact200 : TopologyByExample.DSpace (sp43) :=
  propLogic44 _ _ fact150 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact201 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic43 _ _ fact151 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact202 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic43 _ _ fact152 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact203 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic43 _ _ fact153 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact204 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic43 _ _ fact154 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact205 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic43 _ _ fact155 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact206 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic43 _ _ fact156 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact207 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic43 _ _ fact157 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact208 : CompactSpace (sp43) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact209 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic43 _ _ fact159 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact210 : ¬(PrespectralSpace (sp43)) :=
  propLogic43 _ _ fact160 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact211 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic44 _ _ fact161 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact212 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic43 _ _ fact162 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact213 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h438 : Nonempty (sp65) := condition196
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact214 : ¬(Finite (sp43)) :=
  propLogic43 _ _ fact164 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact215 : ¬(Countable (sp43)) :=
  propLogic43 _ _ fact165 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact216 : ¬(FirstCountableTopology (sp43)) :=
  propLogic43 _ _ fact166 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact217 : ¬(SecondCountableTopology (sp43)) :=
  propLogic43 _ _ fact167 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact218 : ¬(BaireSpace (sp43)) :=
  propLogic43 _ _ fact168 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact219 : T0Space (sp43) :=
  propLogic44 _ _ fact169 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact220 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic68 _ _ _ Shared00.fact980 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : ¬(T1Space (sp17)) :=
  propLogic68 _ _ _ Shared00.fact983 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic68 _ _ _ Shared00.fact970 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : ¬(T2Space (sp17)) :=
  propLogic68 _ _ _ Shared00.fact984 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic68 _ _ _ Shared00.fact965 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic68 _ _ _ Shared00.fact985 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic68 _ _ _ Shared00.fact978 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic67 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic67 _ _ _ Shared03.fact94 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic67 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic67 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic76 _ _ _ Shared03.fact87 Shared00.fact962 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(CompactSpace (sp17)) :=
  propLogic67 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : LocallyCompactSpace (sp17) :=
  propLogic76 _ _ _ Shared03.fact86 Shared00.fact971 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(PrespectralSpace (sp17)) :=
  propLogic67 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic68 _ _ _ Shared00.fact954 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic67 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic67 _ _ _ Shared03.fact77 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(Finite (sp17)) :=
  propLogic67 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : ¬(Countable (sp17)) :=
  propLogic67 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : FirstCountableTopology (sp17) :=
  propLogic76 _ _ _ Shared03.fact92 Shared00.fact969 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : ¬(SecondCountableTopology (sp17)) :=
  propLogic67 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : ¬(BaireSpace (sp17)) :=
  propLogic68 _ _ _ Shared00.fact952 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : T0Space (sp17) :=
  propLogic76 _ _ _ Shared03.fact96 Shared00.fact981 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : TopologyByExample.TDSpace (sp32) :=
  propLogic76 _ _ _ Shared03.fact80 Shared01.fact685 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact245 : ¬(T1Space (sp32)) :=
  propLogic68 _ _ _ Shared01.fact688 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact678 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(T2Space (sp32)) :=
  propLogic68 _ _ _ Shared01.fact690 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact672 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact691 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact250 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact684 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic67 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic67 _ _ _ Shared03.fact94 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic67 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic67 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic76 _ _ _ Shared03.fact87 Shared01.fact666 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : ¬(CompactSpace (sp32)) :=
  propLogic67 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : LocallyCompactSpace (sp32) :=
  propLogic76 _ _ _ Shared03.fact86 Shared01.fact679 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : ¬(PrespectralSpace (sp32)) :=
  propLogic67 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact660 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic67 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact261 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic67 _ _ _ Shared03.fact77 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact262 : ¬(Finite (sp32)) :=
  propLogic67 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact263 : ¬(Countable (sp32)) :=
  propLogic67 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : FirstCountableTopology (sp32) :=
  propLogic76 _ _ _ Shared03.fact92 Shared01.fact675 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact265 : ¬(SecondCountableTopology (sp32)) :=
  propLogic67 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact266 : ¬(BaireSpace (sp32)) :=
  propLogic68 _ _ _ Shared01.fact654 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact267 : T0Space (sp32) :=
  propLogic76 _ _ _ Shared03.fact96 Shared01.fact687 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact268 : TopologyByExample.TDSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact80 Shared00.fact702 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact269 : ¬(T1Space (sp24)) :=
  propLogic94 _ _ _ Shared00.fact706 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact270 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic94 _ _ _ Shared00.fact693 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact271 : ¬(T2Space (sp24)) :=
  propLogic94 _ _ _ Shared00.fact708 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact272 : TopologyByExample.DSpace TopologyByExample.LongRay :=
  propLogic3 _ _ Shared03.fact68 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact273 : TopologyByExample.DSpace (sp24) :=
  propLogic93 _ _ _ fact272 Shared00.fact684 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact274 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic94 _ _ _ Shared00.fact709 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact275 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic94 _ _ _ Shared00.fact701 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact276 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic95 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact277 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact94 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact278 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact279 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact280 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact87 Shared00.fact681 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact281 : ¬(CompactSpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact282 : LocallyCompactSpace (sp24) :=
  propLogic93 _ _ _ Shared03.fact86 Shared00.fact694 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact283 : ¬(PrespectralSpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact284 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic94 _ _ _ Shared00.fact673 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact285 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact286 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic95 _ _ _ Shared03.fact77 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact287 : ¬(Finite (sp24)) :=
  propLogic95 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact288 : ¬(Countable (sp24)) :=
  propLogic95 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact289 : FirstCountableTopology (sp24) :=
  propLogic93 _ _ _ Shared03.fact92 Shared00.fact691 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact290 : ¬(SecondCountableTopology (sp24)) :=
  propLogic95 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact291 : ¬(BaireSpace (sp24)) :=
  propLogic94 _ _ _ Shared00.fact671 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact292 : T0Space (sp24) :=
  propLogic93 _ _ _ Shared03.fact96 Shared00.fact704 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact293 : TopologyByExample.TDSpace (sp33) :=
  propLogic93 _ _ _ Shared03.fact80 Shared03.fact271 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact294 : T1Space (sp33) :=
  propLogic93 _ _ _ Shared03.fact68 Shared03.fact487 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact295 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic94 _ _ _ Shared03.fact485 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact296 : ¬(T2Space (sp33)) :=
  propLogic94 _ _ _ Shared03.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact297 : TopologyByExample.DSpace (sp33) :=
  propLogic93 _ _ _ fact272 Shared03.fact244 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact298 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic94 _ _ _ Shared03.fact279 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact299 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic94 _ _ _ Shared03.fact267 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact300 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic95 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact301 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic95 _ _ _ Shared03.fact94 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact302 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic95 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact303 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic95 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact304 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic93 _ _ _ Shared03.fact87 Shared03.fact483 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact305 : ¬(CompactSpace (sp33)) :=
  propLogic95 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact306 : LocallyCompactSpace (sp33) :=
  propLogic93 _ _ _ Shared03.fact86 Shared03.fact486 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact307 : ¬(PrespectralSpace (sp33)) :=
  propLogic95 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact308 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic94 _ _ _ Shared03.fact237 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact309 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic95 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact310 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic95 _ _ _ Shared03.fact77 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact311 : ¬(Finite (sp33)) :=
  propLogic95 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact312 : ¬(Countable (sp33)) :=
  propLogic95 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact313 : FirstCountableTopology (sp33) :=
  propLogic93 _ _ _ Shared03.fact92 Shared03.fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact314 : ¬(SecondCountableTopology (sp33)) :=
  propLogic95 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact315 : ¬(BaireSpace (sp33)) :=
  propLogic94 _ _ _ Shared03.fact232 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact316 : T0Space (sp33) :=
  propLogic93 _ _ _ Shared03.fact96 Shared03.fact275 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact317 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic43 _ _ fact220 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition318 : Nonempty TopologyByExample.LongRay := by
  have h650 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty (sp17) := by
  have h651 : Nonempty TopologyByExample.LongRay := condition318
  let : Nonempty TopologyByExample.LongRay := h651
  have h649 : Nonempty (sp17) := inferInstance
  exact h649
private theorem fact320 : ¬(T1Space (sp8)) :=
  have _h652 : Nonempty (sp17) := condition319
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact321 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h655 : Nonempty (sp17) := condition319
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact322 : ¬(T2Space (sp8)) :=
  have _h658 : Nonempty (sp17) := condition319
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact323 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic43 _ _ fact224 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact324 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic43 _ _ fact225 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact325 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic43 _ _ fact226 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact326 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic43 _ _ fact227 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact327 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic43 _ _ fact228 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact328 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic43 _ _ fact229 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact329 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic43 _ _ fact230 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact330 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic44 _ _ fact231 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact331 : CompactSpace (sp8) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact332 : LocallyCompactSpace (sp8) :=
  propLogic44 _ _ fact233 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact333 : ¬(PrespectralSpace (sp8)) :=
  propLogic43 _ _ fact234 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact334 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic43 _ _ fact235 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact335 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ fact236 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h687 : Nonempty (sp17) := condition319
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact337 : ¬(Finite (sp8)) :=
  propLogic43 _ _ fact238 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact338 : ¬(Countable (sp8)) :=
  propLogic43 _ _ fact239 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact339 : FirstCountableTopology (sp8) :=
  propLogic44 _ _ fact240 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact340 : ¬(SecondCountableTopology (sp8)) :=
  propLogic43 _ _ fact241 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact341 : ¬(BaireSpace (sp8)) :=
  propLogic43 _ _ fact242 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact342 : T0Space (sp8) :=
  propLogic44 _ _ fact243 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact343 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic46 _ _ _ Shared02.fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact344 : ¬(T1Space (sp56)) :=
  propLogic46 _ _ _ Shared02.fact799 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact345 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic46 _ _ _ Shared02.fact794 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact346 : ¬(T2Space (sp56)) :=
  propLogic46 _ _ _ Shared02.fact800 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact347 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic46 _ _ _ Shared02.fact790 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact348 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic46 _ _ _ Shared02.fact793 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact349 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic46 _ _ _ Shared02.fact797 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact350 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic48 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact351 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic48 _ _ _ Shared03.fact94 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact352 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic48 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact353 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic48 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact354 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact87 Shared02.fact789 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact355 : ¬(CompactSpace (sp56)) :=
  propLogic48 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact356 : LocallyCompactSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact86 Shared02.fact788 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact357 : ¬(PrespectralSpace (sp56)) :=
  propLogic48 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact358 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic47 _ _ _ Shared03.fact82 Shared02.fact786 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact359 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic48 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic48 _ _ _ Shared03.fact77 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact361 : ¬(Finite (sp56)) :=
  propLogic48 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact362 : ¬(Countable (sp56)) :=
  propLogic48 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact363 : FirstCountableTopology (sp56) :=
  propLogic47 _ _ _ Shared03.fact92 Shared02.fact792 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact364 : ¬(SecondCountableTopology (sp56)) :=
  propLogic48 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact365 : ¬(BaireSpace (sp56)) :=
  propLogic46 _ _ _ Shared02.fact784 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact366 : T0Space (sp56) :=
  propLogic47 _ _ _ Shared03.fact96 Shared02.fact778 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact367 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic94 _ _ _ Shared01.fact411 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact368 : ¬(T1Space (sp36)) :=
  propLogic94 _ _ _ Shared01.fact415 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact369 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic94 _ _ _ Shared01.fact405 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact370 : ¬(T2Space (sp36)) :=
  propLogic94 _ _ _ Shared01.fact416 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : TopologyByExample.DSpace (sp36) :=
  propLogic93 _ _ _ fact272 Shared01.fact400 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact372 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic94 _ _ _ Shared01.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact373 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic94 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact374 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic95 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact375 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact94 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact377 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact378 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic93 _ _ _ Shared03.fact87 Shared01.fact396 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact379 : ¬(CompactSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact380 : LocallyCompactSpace (sp36) :=
  propLogic93 _ _ _ Shared03.fact86 Shared01.fact406 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact381 : ¬(PrespectralSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact382 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic93 _ _ _ Shared03.fact82 Shared01.fact387 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact383 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact384 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic95 _ _ _ Shared03.fact77 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact385 : ¬(Finite (sp36)) :=
  propLogic95 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact386 : ¬(Countable (sp36)) :=
  propLogic95 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact387 : FirstCountableTopology (sp36) :=
  propLogic93 _ _ _ Shared03.fact92 Shared01.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact388 : ¬(SecondCountableTopology (sp36)) :=
  propLogic95 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact389 : ¬(BaireSpace (sp36)) :=
  propLogic94 _ _ _ Shared01.fact383 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact390 : T0Space (sp36) :=
  propLogic93 _ _ _ Shared03.fact96 Shared01.fact413 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact391 : TopologyByExample.TDSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact80 Shared01.fact232 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact392 : ¬(T1Space (sp39)) :=
  propLogic46 _ _ _ Shared01.fact234 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact227 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact394 : ¬(T2Space (sp39)) :=
  propLogic46 _ _ _ Shared01.fact235 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact395 : TopologyByExample.DSpace (sp39) :=
  propLogic47 _ _ _ fact272 Shared01.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact396 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact236 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact397 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact231 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact398 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic48 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact399 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic48 _ _ _ Shared03.fact94 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact400 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic48 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact401 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic48 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact402 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact87 Shared01.fact222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact403 : ¬(CompactSpace (sp39)) :=
  propLogic48 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact404 : LocallyCompactSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact86 Shared01.fact228 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact405 : ¬(PrespectralSpace (sp39)) :=
  propLogic48 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact406 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic47 _ _ _ Shared03.fact82 Shared01.fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic48 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic48 _ _ _ Shared03.fact77 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact409 : ¬(Finite (sp39)) :=
  propLogic48 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact410 : ¬(Countable (sp39)) :=
  propLogic48 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact411 : FirstCountableTopology (sp39) :=
  propLogic47 _ _ _ Shared03.fact92 Shared01.fact226 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact412 : ¬(SecondCountableTopology (sp39)) :=
  propLogic48 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact413 : ¬(BaireSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact218 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact414 : T0Space (sp39) :=
  propLogic47 _ _ _ Shared03.fact96 Shared01.fact233 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact415 : TopologyByExample.TDSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact80 Shared03.fact269 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact416 : T1Space (sp64) :=
  propLogic76 _ _ _ Shared03.fact68 Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact417 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact418 : ¬(T2Space (sp64)) :=
  propLogic68 _ _ _ Shared02.fact678 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact419 : TopologyByExample.DSpace (sp64) :=
  propLogic76 _ _ _ fact272 Shared03.fact242 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact420 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact265 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact421 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact266 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact422 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic68 _ _ _ Shared02.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact423 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact641 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact424 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact616 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact425 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact615 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact426 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact87 Shared03.fact482 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact427 : ¬(CompactSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact428 : LocallyCompactSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact86 Shared03.fact481 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact429 : ¬(PrespectralSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact430 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic76 _ _ _ Shared03.fact82 Shared01.fact109 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact431 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic67 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact432 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact682 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact433 : ¬(Finite (sp64)) :=
  propLogic68 _ _ _ Shared02.fact664 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact434 : ¬(Countable (sp64)) :=
  propLogic67 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact435 : FirstCountableTopology (sp64) :=
  propLogic76 _ _ _ Shared03.fact92 Shared03.fact250 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact436 : ¬(SecondCountableTopology (sp64)) :=
  propLogic67 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact437 : ¬(BaireSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact231 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact438 : T0Space (sp64) :=
  propLogic76 _ _ _ Shared03.fact96 Shared03.fact273 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact439 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic43 _ _ fact343 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition440 : Nonempty (sp56) := by
  have h897 : Nonempty TopologyByExample.LongRay := condition318
  let : Nonempty TopologyByExample.LongRay := h897
  have h896 : Nonempty (sp56) := inferInstance
  exact h896
private theorem fact441 : ¬(T1Space (sp30)) :=
  have _h898 : Nonempty (sp56) := condition440
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact442 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h901 : Nonempty (sp56) := condition440
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact443 : ¬(T2Space (sp30)) :=
  have _h904 : Nonempty (sp56) := condition440
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact444 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic43 _ _ fact347 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact445 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic43 _ _ fact348 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact446 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic43 _ _ fact349 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact447 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic43 _ _ fact350 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact448 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic43 _ _ fact351 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact449 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic43 _ _ fact352 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact450 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic43 _ _ fact353 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact451 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic44 _ _ fact354 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact452 : CompactSpace (sp30) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact453 : LocallyCompactSpace (sp30) :=
  propLogic44 _ _ fact356 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact454 : ¬(PrespectralSpace (sp30)) :=
  propLogic43 _ _ fact357 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact455 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic44 _ _ fact358 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact456 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic43 _ _ fact359 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact457 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h933 : Nonempty (sp56) := condition440
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact458 : ¬(Finite (sp30)) :=
  propLogic43 _ _ fact361 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact459 : ¬(Countable (sp30)) :=
  propLogic43 _ _ fact362 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact460 : FirstCountableTopology (sp30) :=
  propLogic44 _ _ fact363 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact461 : ¬(SecondCountableTopology (sp30)) :=
  propLogic43 _ _ fact364 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact462 : ¬(BaireSpace (sp30)) :=
  propLogic43 _ _ fact365 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact463 : T0Space (sp30) :=
  propLogic44 _ _ fact366 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact464 : TopologyByExample.TDSpace (sp42) :=
  propLogic44 _ _ fact415 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition465 : Nonempty (sp64) := by
  have h951 : Nonempty TopologyByExample.LongRay := condition318
  let : Nonempty TopologyByExample.LongRay := h951
  have h950 : Nonempty (sp64) := inferInstance
  exact h950
private theorem fact466 : ¬(T1Space (sp42)) :=
  have _h952 : Nonempty (sp64) := condition465
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact467 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h955 : Nonempty (sp64) := condition465
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact468 : ¬(T2Space (sp42)) :=
  have _h958 : Nonempty (sp64) := condition465
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact469 : TopologyByExample.DSpace (sp42) :=
  propLogic44 _ _ fact419 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact470 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic43 _ _ fact420 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact471 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic43 _ _ fact421 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact472 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic43 _ _ fact422 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact473 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic43 _ _ fact423 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact474 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic43 _ _ fact424 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact475 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic43 _ _ fact425 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact476 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic44 _ _ fact426 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact477 : CompactSpace (sp42) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact478 : LocallyCompactSpace (sp42) :=
  propLogic44 _ _ fact428 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact479 : ¬(PrespectralSpace (sp42)) :=
  propLogic43 _ _ fact429 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact480 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic44 _ _ fact430 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact481 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic43 _ _ fact431 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact482 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h987 : Nonempty (sp64) := condition465
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact483 : ¬(Finite (sp42)) :=
  propLogic43 _ _ fact433 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact484 : ¬(Countable (sp42)) :=
  propLogic43 _ _ fact434 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact485 : FirstCountableTopology (sp42) :=
  propLogic44 _ _ fact435 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact486 : ¬(SecondCountableTopology (sp42)) :=
  propLogic43 _ _ fact436 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact487 : ¬(BaireSpace (sp42)) :=
  propLogic43 _ _ fact437 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact488 : T0Space (sp42) :=
  propLogic44 _ _ fact438 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact489 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1089 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact490 : ¬(T1Space (sp6)) :=
  have _h1004 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition50
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact491 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1007 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition50
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact492 : ¬(T2Space (sp6)) :=
  have _h1010 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition50
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact493 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1074 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1091 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact495 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1088 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact496 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic96 _ _ Shared00.fact1045 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact497 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ Shared00.fact1085 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact498 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1054 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact499 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1058 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact500 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1069 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact501 : ¬(CompactSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1062 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact502 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1081 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact503 : ¬(PrespectralSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1063 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact504 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1059 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact505 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic43 _ _ Shared00.fact1083 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact506 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1039 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition50
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact507 : ¬(Finite (sp6)) :=
  propLogic43 _ _ Shared00.fact1077 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact508 : ¬(Countable (sp6)) :=
  propLogic43 _ _ Shared00.fact1073 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact509 : ¬(FirstCountableTopology (sp6)) :=
  propLogic43 _ _ Shared00.fact1080 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact510 : ¬(SecondCountableTopology (sp6)) :=
  propLogic43 _ _ Shared00.fact1087 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact511 : BaireSpace (sp6) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact512 : T0Space (sp6) :=
  propLogic44 _ _ Shared00.fact1090 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact513 : TopologyByExample.TDSpace (sp15) :=
  propLogic93 _ _ _ Shared02.fact257 Shared02.fact547 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(T1Space (sp15)) :=
  propLogic94 _ _ _ Shared02.fact550 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic94 _ _ _ Shared02.fact533 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : ¬(T2Space (sp15)) :=
  propLogic94 _ _ _ Shared02.fact552 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic94 _ _ _ Shared02.fact525 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic94 _ _ _ Shared02.fact553 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic94 _ _ _ Shared02.fact545 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic95 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic95 _ _ _ Shared02.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic95 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic95 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact524 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic95 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact525 : ¬(CompactSpace (sp15)) :=
  propLogic95 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic95 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : ¬(PrespectralSpace (sp15)) :=
  propLogic95 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic94 _ _ _ Shared02.fact511 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic95 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact530 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic95 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact531 : ¬(Finite (sp15)) :=
  propLogic95 _ _ _ Shared02.fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact532 : ¬(Countable (sp15)) :=
  propLogic95 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : ¬(FirstCountableTopology (sp15)) :=
  propLogic95 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(SecondCountableTopology (sp15)) :=
  propLogic95 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : BaireSpace (sp15) :=
  propLogic93 _ _ _ Shared02.fact256 Shared02.fact509 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : T0Space (sp15) :=
  propLogic93 _ _ _ Shared02.fact250 Shared02.fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : TopologyByExample.TDSpace (sp26) :=
  propLogic93 _ _ _ Shared02.fact257 Shared01.fact471 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact538 : ¬(T1Space (sp26)) :=
  propLogic94 _ _ _ Shared01.fact474 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact539 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic94 _ _ _ Shared01.fact466 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact540 : ¬(T2Space (sp26)) :=
  propLogic94 _ _ _ Shared01.fact475 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact541 : TopologyByExample.DSpace (sp26) :=
  propLogic93 _ _ _ Shared02.fact270 Shared01.fact464 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact542 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic94 _ _ _ Shared01.fact476 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact543 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic94 _ _ _ Shared01.fact468 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact544 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic95 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact545 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact546 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact547 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact548 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact549 : ¬(CompactSpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact550 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact551 : ¬(PrespectralSpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact552 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic94 _ _ _ Shared01.fact456 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact553 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic95 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact555 : ¬(Finite (sp26)) :=
  propLogic95 _ _ _ Shared02.fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact556 : ¬(Countable (sp26)) :=
  propLogic95 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact557 : ¬(FirstCountableTopology (sp26)) :=
  propLogic95 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact558 : ¬(SecondCountableTopology (sp26)) :=
  propLogic95 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact559 : BaireSpace (sp26) :=
  propLogic93 _ _ _ Shared02.fact256 Shared01.fact454 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact560 : T0Space (sp26) :=
  propLogic93 _ _ _ Shared02.fact250 Shared01.fact472 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact561 : TopologyByExample.TDSpace (sp35) :=
  propLogic93 _ _ _ Shared02.fact257 Shared03.fact523 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact562 : T1Space (sp35) :=
  propLogic93 _ _ _ Shared02.fact243 Shared03.fact526 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact563 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic94 _ _ _ Shared03.fact513 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact564 : ¬(T2Space (sp35)) :=
  propLogic94 _ _ _ Shared03.fact527 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact565 : TopologyByExample.DSpace (sp35) :=
  propLogic93 _ _ _ Shared02.fact270 Shared03.fact509 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact566 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic94 _ _ _ Shared03.fact528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact567 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic94 _ _ _ Shared03.fact521 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact568 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic95 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact569 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic95 _ _ _ Shared02.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact570 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic95 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact571 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic95 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact572 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic95 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact573 : ¬(CompactSpace (sp35)) :=
  propLogic95 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact574 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic95 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact575 : ¬(PrespectralSpace (sp35)) :=
  propLogic95 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact576 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic94 _ _ _ Shared03.fact497 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic95 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact578 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic95 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact579 : ¬(Finite (sp35)) :=
  propLogic95 _ _ _ Shared02.fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact580 : ¬(Countable (sp35)) :=
  propLogic95 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact581 : ¬(FirstCountableTopology (sp35)) :=
  propLogic95 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact582 : ¬(SecondCountableTopology (sp35)) :=
  propLogic95 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact583 : BaireSpace (sp35) :=
  propLogic93 _ _ _ Shared02.fact256 Shared03.fact495 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact584 : T0Space (sp35) :=
  propLogic93 _ _ _ Shared02.fact250 Shared03.fact525 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact585 : TopologyByExample.TDSpace (sp48) :=
  propLogic15 _ _ _ Shared02.fact257 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition586 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1201 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1201
private theorem fact587 : ¬(T1Space (sp48)) :=
  have _h1200 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1202 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic46 _ _ _ Shared02.fact322 («conditional_rule.product-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact588 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1205 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1206 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic81 _ _ _ Shared02.fact316 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact589 : ¬(T2Space (sp48)) :=
  have _h1209 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1210 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic46 _ _ _ Shared02.fact323 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact590 : TopologyByExample.DSpace (sp48) :=
  propLogic15 _ _ _ Shared02.fact270 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact591 : TopologyByExample.SoberSpace (sp48) :=
  propLogic15 _ _ _ Shared02.fact262 Shared03.fact381 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact592 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic4 _ _ fact591 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact593 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h1219 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact247 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact594 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h1223 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic58 _ _ _ _ _ Shared02.fact276 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact595 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h1227 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1228 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact255 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact596 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h1231 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1232 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact258 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact597 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  have _h1235 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1236 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact266 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact598 : ¬(CompactSpace (sp48)) :=
  have _h1239 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1240 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact261 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact599 : ¬(LocallyCompactSpace (sp48)) :=
  have _h1243 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1244 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic57 _ _ _ Shared02.fact265 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact600 : ¬(PrespectralSpace (sp48)) :=
  have _h1247 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact254 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact601 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h1251 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1252 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic61 _ _ _ _ _ Shared03.fact386 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact602 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h1255 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1256 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact275 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact603 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1259 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1260 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact253 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact604 : ¬(Finite (sp48)) :=
  have _h1263 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1264 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact272 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact605 : ¬(Countable (sp48)) :=
  have _h1267 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1268 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact269 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact606 : ¬(FirstCountableTopology (sp48)) :=
  have _h1271 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic40 _ _ Shared02.fact274 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact607 : ¬(SecondCountableTopology (sp48)) :=
  have _h1274 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic40 _ _ Shared02.fact277 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact608 : BaireSpace (sp48) :=
  have _h1277 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1278 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic60 _ _ _ _ _ _ _ Shared02.fact256 Shared03.fact377 Shared03.fact382 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact609 : T0Space (sp48) :=
  propLogic15 _ _ _ Shared02.fact250 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact610 : TopologyByExample.TDSpace (sp51) :=
  propLogic16 _ _ _ Shared02.fact257 Shared03.fact270 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact611 : T1Space (sp51) :=
  propLogic16 _ _ _ Shared02.fact243 Shared03.fact215 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition612 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1288 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1288
private theorem fact613 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1287 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1289 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic71 _ _ _ Shared03.fact484 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact614 : ¬(T2Space (sp51)) :=
  have _h1292 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1293 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact488 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact615 : TopologyByExample.DSpace (sp51) :=
  propLogic16 _ _ _ Shared02.fact270 Shared03.fact243 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact616 : TopologyByExample.SoberSpace (sp51) :=
  propLogic16 _ _ _ Shared02.fact262 Shared03.fact341 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact617 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic4 _ _ fact616 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact618 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1302 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1303 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact218 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact619 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1306 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1307 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic73 _ _ _ _ _ Shared03.fact260 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact620 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1310 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1311 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact224 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact621 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1314 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1315 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact223 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact622 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  have _h1318 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1319 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic67 _ _ _ Shared02.fact266 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact623 : ¬(CompactSpace (sp51)) :=
  have _h1322 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1323 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic67 _ _ _ Shared02.fact261 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact624 : ¬(LocallyCompactSpace (sp51)) :=
  have _h1326 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1327 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic100 _ _ _ Shared02.fact265 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact625 : ¬(PrespectralSpace (sp51)) :=
  have _h1330 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1331 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic67 _ _ _ Shared02.fact254 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact626 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1334 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1335 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic66 _ _ _ _ _ Shared03.fact236 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1338 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1339 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact257 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1342 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1343 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact216 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact629 : ¬(Finite (sp51)) :=
  have _h1346 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1347 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact246 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact630 : ¬(Countable (sp51)) :=
  have _h1350 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1351 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact239 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact631 : ¬(FirstCountableTopology (sp51)) :=
  have _h1354 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic40 _ _ Shared02.fact274 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact632 : ¬(SecondCountableTopology (sp51)) :=
  have _h1357 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic40 _ _ Shared02.fact277 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact633 : BaireSpace (sp51) :=
  have _h1360 : Nonempty TopologyByExample.MisraE0 := condition49
  have _h1361 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic79 _ _ _ _ _ _ _ Shared02.fact256 Shared03.fact340 Shared03.fact342 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact634 : T0Space (sp51) :=
  propLogic16 _ _ _ Shared02.fact250 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact635 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic38 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact636 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic38 _ _ fact54 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact637 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact636 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact638 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic38 _ _ fact65 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact639 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact638 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact640 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact641 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h1380 : Nonempty ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition50
  propLogic45 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact642 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic40 _ _ fact641 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact643 : ¬(T2Space (sp2)) :=
  propLogic21 _ _ _ fact640 fact642 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact644 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic38 _ _ fact55 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact645 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic38 _ _ fact56 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact646 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic40 _ _ fact57 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact647 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic98 _ _ _ fact58 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact648 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic38 _ _ fact59 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact649 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic38 _ _ fact60 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact650 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic38 _ _ fact61 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact651 : CompactSpace (sp2) :=
  propLogic37 _ _ fact62 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact652 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic38 _ _ fact63 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact653 : ¬(PrespectralSpace (sp2)) :=
  propLogic38 _ _ fact64 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact654 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic38 _ _ fact66 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact655 : LocallyPathConnectedSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp9)))
private theorem fact656 : LocallyConnectedSpace (sp2) :=
  propLogic3 _ _ fact655 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact657 : CountablyCompactSpace (sp9) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact658 : CountablyCompactSpace (sp2) :=
  propLogic37 _ _ fact657 («conditional_rule.closed-extension-countably-compact» (X := (sp9)))
private theorem fact659 : ¬(FirstCountableTopology (sp2)) :=
  propLogic38 _ _ fact70 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact660 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic11 _ _ _ fact658 fact659 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic11 _ _ _ fact656 fact660 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact662 : ¬(Finite (sp2)) :=
  propLogic38 _ _ fact68 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact663 : ¬(Countable (sp2)) :=
  propLogic38 _ _ fact69 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact664 : ¬(SecondCountableTopology (sp2)) :=
  propLogic38 _ _ fact71 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact665 : BaireSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact666 : T0Space (sp2) :=
  propLogic37 _ _ fact73 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact667 : TopologyByExample.TDSpace (sp21) :=
  propLogic44 _ _ fact610 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition668 : Nonempty (sp51) := by
  have h1434 : Nonempty TopologyByExample.MisraE0 := condition49
  let : Nonempty TopologyByExample.MisraE0 := h1434
  have h1435 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1435
  have h1433 : Nonempty (sp51) := inferInstance
  exact h1433
private theorem fact669 : ¬(T1Space (sp21)) :=
  have _h1436 : Nonempty (sp51) := condition668
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact670 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1439 : Nonempty (sp51) := condition668
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact671 : ¬(T2Space (sp21)) :=
  have _h1442 : Nonempty (sp51) := condition668
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact672 : TopologyByExample.DSpace (sp21) :=
  propLogic44 _ _ fact615 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact673 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic44 _ _ fact617 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact674 : TopologyByExample.SoberSpace (sp21) :=
  propLogic44 _ _ fact616 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact675 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic43 _ _ fact618 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact676 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic43 _ _ fact619 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact677 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic43 _ _ fact620 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact678 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic43 _ _ fact621 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact679 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic43 _ _ fact622 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact680 : CompactSpace (sp21) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact681 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic43 _ _ fact624 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact682 : ¬(PrespectralSpace (sp21)) :=
  propLogic43 _ _ fact625 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact683 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic43 _ _ fact626 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact684 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic43 _ _ fact627 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1471 : Nonempty (sp51) := condition668
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact686 : ¬(Finite (sp21)) :=
  propLogic43 _ _ fact629 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact687 : ¬(Countable (sp21)) :=
  propLogic43 _ _ fact630 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact688 : ¬(FirstCountableTopology (sp21)) :=
  propLogic43 _ _ fact631 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact689 : ¬(SecondCountableTopology (sp21)) :=
  propLogic43 _ _ fact632 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact690 : BaireSpace (sp21) :=
  propLogic44 _ _ fact633 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact691 : T0Space (sp21) :=
  propLogic44 _ _ fact634 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact692 : TopologyByExample.TDSpace (sp37) :=
  propLogic15 _ _ _ Shared02.fact214 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition693 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h1488 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1488
private theorem fact694 : ¬(T1Space (sp37)) :=
  have _h1489 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1490 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic46 _ _ _ Shared02.fact322 («conditional_rule.product-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1493 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1494 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic81 _ _ _ Shared02.fact316 («conditional_rule.product-kc-space-factors» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact696 : ¬(T2Space (sp37)) :=
  have _h1497 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1498 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic46 _ _ _ Shared02.fact323 («conditional_rule.product-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact697 : TopologyByExample.DSpace (sp37) :=
  propLogic15 _ _ _ Shared02.fact225 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact698 : TopologyByExample.SoberSpace (sp37) :=
  propLogic15 _ _ _ Shared02.fact239 Shared03.fact381 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact699 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic4 _ _ fact698 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp37)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp37)) :=
  have _h1507 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1508 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact195 («conditional_rule.product-alexandrov» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact701 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have _h1511 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1512 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic58 _ _ _ _ _ Shared02.fact236 («conditional_rule.product-scott-transfers» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact702 : ¬(TopologyByExample.BSpace (sp37)) :=
  have _h1515 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1516 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact207 («conditional_rule.product-b-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact703 : ¬(TopologyByExample.CSpace (sp37)) :=
  have _h1519 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1520 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact215 («conditional_rule.product-c-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact704 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic15 _ _ _ Shared02.fact220 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact705 : CompactSpace (sp37) :=
  propLogic15 _ _ _ Shared02.fact216 Shared03.fact389 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact706 : LocallyCompactSpace (sp37) :=
  propLogic15 _ _ _ Shared02.fact219 Shared03.fact377 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact707 : ¬(PrespectralSpace (sp37)) :=
  have _h1529 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1530 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact206 («conditional_rule.product-compact-open-basis» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact708 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have _h1533 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1534 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic61 _ _ _ _ _ Shared03.fact386 («conditional_rule.product-coherent-transfers» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact709 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have _h1537 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1538 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact235 («conditional_rule.product-noetherian» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact710 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1541 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1542 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact205 («conditional_rule.product-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact711 : ¬(Finite (sp37)) :=
  have _h1545 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1546 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact229 («conditional_rule.product-finite» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact712 : ¬(Countable (sp37)) :=
  have _h1549 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1550 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared02.fact224 («conditional_rule.product-countable» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact713 : ¬(FirstCountableTopology (sp37)) :=
  have _h1553 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic40 _ _ Shared02.fact233 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact714 : ¬(SecondCountableTopology (sp37)) :=
  have _h1556 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic40 _ _ Shared02.fact238 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact715 : BaireSpace (sp37) :=
  have _h1559 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition693
  have _h1560 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic60 _ _ _ _ _ _ _ Shared02.fact211 Shared03.fact377 Shared03.fact382 («conditional_rule.product-baire-transfers» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact716 : T0Space (sp37) :=
  propLogic15 _ _ _ Shared02.fact241 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact717 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic43 _ _ fact74 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact718 : ¬(T1Space (sp29)) :=
  have _h1567 : Nonempty (sp57) := condition171
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact719 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1570 : Nonempty (sp57) := condition171
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact720 : ¬(T2Space (sp29)) :=
  have _h1573 : Nonempty (sp57) := condition171
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact721 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic43 _ _ fact78 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact722 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic43 _ _ fact79 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact723 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic43 _ _ fact80 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact724 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic96 _ _ fact81 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact725 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic97 _ _ _ fact82 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact726 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic43 _ _ fact83 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact727 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic43 _ _ fact84 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact728 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic43 _ _ fact85 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact729 : ¬(CompactSpace (sp29)) :=
  propLogic43 _ _ fact86 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact730 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic43 _ _ fact87 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact731 : ¬(PrespectralSpace (sp29)) :=
  propLogic43 _ _ fact88 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact732 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic44 _ _ fact89 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact733 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic43 _ _ fact90 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact734 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1602 : Nonempty (sp57) := condition171
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact735 : ¬(Finite (sp29)) :=
  propLogic43 _ _ fact92 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact736 : ¬(Countable (sp29)) :=
  propLogic43 _ _ fact93 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact737 : ¬(FirstCountableTopology (sp29)) :=
  propLogic43 _ _ fact94 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact738 : ¬(SecondCountableTopology (sp29)) :=
  propLogic43 _ _ fact95 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact739 : BaireSpace (sp29) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact740 : T0Space (sp29) :=
  propLogic44 _ _ fact97 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact741 : TopologyByExample.TDSpace (sp45) :=
  propLogic76 _ _ _ Shared02.fact257 Shared03.fact26 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact742 : ¬(T1Space (sp45)) :=
  propLogic68 _ _ _ Shared03.fact27 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic68 _ _ _ Shared03.fact24 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact744 : ¬(T2Space (sp45)) :=
  propLogic68 _ _ _ Shared03.fact28 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact745 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic68 _ _ _ Shared03.fact18 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact746 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic68 _ _ _ Shared03.fact23 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact747 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic68 _ _ _ Shared03.fact25 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact748 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic67 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact749 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic68 _ _ _ Shared03.fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact750 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact751 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact752 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact753 : ¬(CompactSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact754 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact755 : ¬(PrespectralSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact756 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic76 _ _ _ Shared02.fact259 Shared03.fact5 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact757 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic67 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic68 _ _ _ Shared03.fact29 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact759 : ¬(Finite (sp45)) :=
  propLogic68 _ _ _ Shared03.fact20 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact760 : ¬(Countable (sp45)) :=
  propLogic68 _ _ _ Shared03.fact17 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact761 : ¬(FirstCountableTopology (sp45)) :=
  propLogic67 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact762 : ¬(SecondCountableTopology (sp45)) :=
  propLogic68 _ _ _ Shared03.fact12 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact763 : BaireSpace (sp45) :=
  propLogic76 _ _ _ Shared02.fact256 Shared03.fact2 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact764 : T0Space (sp45) :=
  propLogic76 _ _ _ Shared02.fact250 Shared03.fact22 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact765 : TopologyByExample.TDSpace (sp41) :=
  propLogic47 _ _ _ Shared02.fact257 Shared02.fact365 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact766 : ¬(T1Space (sp41)) :=
  propLogic46 _ _ _ Shared02.fact368 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic46 _ _ _ Shared02.fact358 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact768 : ¬(T2Space (sp41)) :=
  propLogic46 _ _ _ Shared02.fact369 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact769 : TopologyByExample.DSpace (sp41) :=
  propLogic47 _ _ _ Shared02.fact270 Shared02.fact352 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact770 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic46 _ _ _ Shared02.fact370 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact771 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic46 _ _ _ Shared02.fact364 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact772 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic48 _ _ _ Shared02.fact247 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact773 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic48 _ _ _ Shared02.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact774 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic48 _ _ _ Shared02.fact255 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact775 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic48 _ _ _ Shared02.fact258 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact776 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic48 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact777 : ¬(CompactSpace (sp41)) :=
  propLogic48 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact778 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic48 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact779 : ¬(PrespectralSpace (sp41)) :=
  propLogic48 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact780 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic47 _ _ _ Shared02.fact259 Shared02.fact342 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact781 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic48 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact782 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic48 _ _ _ Shared02.fact253 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact783 : ¬(Finite (sp41)) :=
  propLogic48 _ _ _ Shared02.fact272 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact784 : ¬(Countable (sp41)) :=
  propLogic48 _ _ _ Shared02.fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact785 : ¬(FirstCountableTopology (sp41)) :=
  propLogic48 _ _ _ Shared02.fact274 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact786 : ¬(SecondCountableTopology (sp41)) :=
  propLogic48 _ _ _ Shared02.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact787 : BaireSpace (sp41) :=
  propLogic47 _ _ _ Shared02.fact256 Shared02.fact338 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact788 : T0Space (sp41) :=
  propLogic47 _ _ _ Shared02.fact250 Shared02.fact367 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact789 : TopologyByExample.TDSpace (sp66) :=
  propLogic76 _ _ _ Shared02.fact257 Shared03.fact522 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact790 : T1Space (sp66) :=
  propLogic76 _ _ _ Shared02.fact243 Shared03.fact507 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact791 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic68 _ _ _ Shared01.fact153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact792 : ¬(T2Space (sp66)) :=
  propLogic68 _ _ _ Shared01.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact793 : TopologyByExample.DSpace (sp66) :=
  propLogic76 _ _ _ Shared02.fact270 Shared03.fact508 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact794 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic68 _ _ _ Shared03.fact519 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact795 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic68 _ _ _ Shared03.fact520 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact796 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic68 _ _ _ Shared02.fact328 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact797 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic68 _ _ _ Shared02.fact361 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact798 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic68 _ _ _ Shared02.fact335 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact799 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic68 _ _ _ Shared02.fact334 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact800 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic67 _ _ _ Shared02.fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact801 : ¬(CompactSpace (sp66)) :=
  propLogic67 _ _ _ Shared02.fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact802 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic67 _ _ _ Shared02.fact265 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact803 : ¬(PrespectralSpace (sp66)) :=
  propLogic67 _ _ _ Shared02.fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact804 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic76 _ _ _ Shared02.fact259 Shared02.fact341 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic67 _ _ _ Shared02.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact806 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic68 _ _ _ Shared01.fact159 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact807 : ¬(Finite (sp66)) :=
  propLogic68 _ _ _ Shared02.fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact808 : ¬(Countable (sp66)) :=
  propLogic68 _ _ _ Shared02.fact350 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact809 : ¬(FirstCountableTopology (sp66)) :=
  propLogic68 _ _ _ Shared03.fact511 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact810 : ¬(SecondCountableTopology (sp66)) :=
  propLogic68 _ _ _ Shared03.fact517 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact811 : BaireSpace (sp66) :=
  propLogic76 _ _ _ Shared02.fact256 Shared03.fact494 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact812 : T0Space (sp66) :=
  propLogic76 _ _ _ Shared02.fact250 Shared03.fact524 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact813 : TopologyByExample.TDSpace (sp60) :=
  propLogic37 _ _ Shared02.fact257 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact814 : ¬(T1Space (sp60)) :=
  have _h1763 : Nonempty TopologyByExample.MisraE0 := condition49
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact815 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1766 : Nonempty TopologyByExample.MisraE0 := condition49
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact816 : ¬(T2Space (sp60)) :=
  have _h1769 : Nonempty TopologyByExample.MisraE0 := condition49
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact817 : TopologyByExample.DSpace (sp60) :=
  propLogic37 _ _ Shared02.fact270 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact818 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic37 _ _ Shared02.fact278 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact819 : TopologyByExample.SoberSpace (sp60) :=
  propLogic37 _ _ Shared02.fact262 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact820 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic40 _ _ Shared02.fact247 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.MisraE0)))
private theorem fact821 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic98 _ _ _ Shared02.fact276 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact822 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic38 _ _ Shared02.fact255 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact823 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic38 _ _ Shared02.fact258 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact824 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic38 _ _ Shared02.fact266 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact825 : ¬(CompactSpace (sp60)) :=
  propLogic38 _ _ Shared02.fact261 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact826 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic38 _ _ Shared02.fact265 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact827 : ¬(PrespectralSpace (sp60)) :=
  propLogic38 _ _ Shared02.fact254 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact828 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic37 _ _ Shared02.fact259 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact829 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic38 _ _ Shared02.fact275 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact830 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1798 : Nonempty TopologyByExample.MisraE0 := condition49
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact831 : ¬(Finite (sp60)) :=
  propLogic38 _ _ Shared02.fact272 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact832 : ¬(Countable (sp60)) :=
  propLogic38 _ _ Shared02.fact269 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact833 : ¬(FirstCountableTopology (sp60)) :=
  propLogic38 _ _ Shared02.fact274 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact834 : ¬(SecondCountableTopology (sp60)) :=
  propLogic38 _ _ Shared02.fact277 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact835 : BaireSpace (sp60) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact836 : T0Space (sp60) :=
  propLogic37 _ _ Shared02.fact250 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact837 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic38 _ _ fact170 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact838 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic38 _ _ fact175 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact839 : ¬(T1Space (sp11)) :=
  propLogic1 _ _ fact838 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp11)))
private theorem fact840 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic38 _ _ fact176 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact841 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic0 _ _ fact840 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact842 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp31)))
private theorem fact843 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp31)) :=
  have _h1827 : Nonempty (sp57) := condition171
  propLogic45 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact844 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic40 _ _ fact843 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp31)))
private theorem fact845 : ¬(T2Space (sp11)) :=
  propLogic21 _ _ _ fact842 fact844 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact846 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic38 _ _ fact177 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact847 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic40 _ _ fact178 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact848 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic98 _ _ _ fact179 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact849 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic38 _ _ fact180 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact850 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic38 _ _ fact181 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact851 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic38 _ _ fact182 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact852 : CompactSpace (sp11) :=
  propLogic37 _ _ fact183 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact853 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic38 _ _ fact184 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact854 : ¬(PrespectralSpace (sp11)) :=
  propLogic38 _ _ fact185 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact855 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic37 _ _ fact186 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact856 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic38 _ _ fact187 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact857 : LocallyPathConnectedSpace (sp11) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp31)))
private theorem fact858 : LocallyConnectedSpace (sp11) :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact859 : CountablyCompactSpace (sp31) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp57)))
private theorem fact860 : CountablyCompactSpace (sp11) :=
  propLogic37 _ _ fact859 («conditional_rule.closed-extension-countably-compact» (X := (sp31)))
private theorem fact861 : ¬(FirstCountableTopology (sp11)) :=
  propLogic38 _ _ fact191 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact862 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic11 _ _ _ fact860 fact861 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact863 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic11 _ _ _ fact858 fact862 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact864 : ¬(Finite (sp11)) :=
  propLogic38 _ _ fact189 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact865 : ¬(Countable (sp11)) :=
  propLogic38 _ _ fact190 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact866 : ¬(SecondCountableTopology (sp11)) :=
  propLogic38 _ _ fact192 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact867 : BaireSpace (sp11) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact868 : T0Space (sp11) :=
  propLogic37 _ _ fact194 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact869 : TopologyByExample.TDSpace (sp44) :=
  propLogic44 _ _ fact789 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition870 : Nonempty (sp66) := by
  have h1881 : Nonempty TopologyByExample.MisraE0 := condition49
  let : Nonempty TopologyByExample.MisraE0 := h1881
  have h1880 : Nonempty (sp66) := inferInstance
  exact h1880
private theorem fact871 : ¬(T1Space (sp44)) :=
  have _h1882 : Nonempty (sp66) := condition870
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact872 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1885 : Nonempty (sp66) := condition870
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact873 : ¬(T2Space (sp44)) :=
  have _h1888 : Nonempty (sp66) := condition870
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact874 : TopologyByExample.DSpace (sp44) :=
  propLogic44 _ _ fact793 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact875 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic43 _ _ fact794 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact876 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic43 _ _ fact795 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact877 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic43 _ _ fact796 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact878 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic43 _ _ fact797 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact879 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic43 _ _ fact798 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact880 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic43 _ _ fact799 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact881 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic43 _ _ fact800 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact882 : CompactSpace (sp44) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact883 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic43 _ _ fact802 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact884 : ¬(PrespectralSpace (sp44)) :=
  propLogic43 _ _ fact803 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact885 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic44 _ _ fact804 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ fact805 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact887 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1917 : Nonempty (sp66) := condition870
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact888 : ¬(Finite (sp44)) :=
  propLogic43 _ _ fact807 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact889 : ¬(Countable (sp44)) :=
  propLogic43 _ _ fact808 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact890 : ¬(FirstCountableTopology (sp44)) :=
  propLogic43 _ _ fact809 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact891 : ¬(SecondCountableTopology (sp44)) :=
  propLogic43 _ _ fact810 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact892 : BaireSpace (sp44) :=
  propLogic44 _ _ fact811 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact893 : T0Space (sp44) :=
  propLogic44 _ _ fact812 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact894 : TopologyByExample.TDSpace (sp63) :=
  propLogic44 _ _ Shared02.fact257 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact895 : ¬(T1Space (sp63)) :=
  have _h1934 : Nonempty TopologyByExample.MisraE0 := condition49
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1937 : Nonempty TopologyByExample.MisraE0 := condition49
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact897 : ¬(T2Space (sp63)) :=
  have _h1940 : Nonempty TopologyByExample.MisraE0 := condition49
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact898 : TopologyByExample.DSpace (sp63) :=
  propLogic44 _ _ Shared02.fact270 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact899 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic44 _ _ Shared02.fact278 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact900 : TopologyByExample.SoberSpace (sp63) :=
  propLogic44 _ _ Shared02.fact262 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact901 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic43 _ _ Shared02.fact247 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact902 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic43 _ _ Shared02.fact276 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact903 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic43 _ _ Shared02.fact255 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact904 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic43 _ _ Shared02.fact258 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact905 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic43 _ _ Shared02.fact266 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact906 : CompactSpace (sp63) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact907 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic43 _ _ Shared02.fact265 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact908 : ¬(PrespectralSpace (sp63)) :=
  propLogic43 _ _ Shared02.fact254 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact909 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic44 _ _ Shared02.fact259 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic43 _ _ Shared02.fact275 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1969 : Nonempty TopologyByExample.MisraE0 := condition49
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact912 : ¬(Finite (sp63)) :=
  propLogic43 _ _ Shared02.fact272 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact913 : ¬(Countable (sp63)) :=
  propLogic43 _ _ Shared02.fact269 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact914 : ¬(FirstCountableTopology (sp63)) :=
  propLogic43 _ _ Shared02.fact274 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact915 : ¬(SecondCountableTopology (sp63)) :=
  propLogic43 _ _ Shared02.fact277 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact916 : BaireSpace (sp63) :=
  propLogic44 _ _ Shared02.fact256 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact917 : T0Space (sp63) :=
  propLogic44 _ _ Shared02.fact250 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact918 : TopologyByExample.TDSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact118 Shared03.fact209 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact919 : T1Space (sp52) :=
  propLogic76 _ _ _ Shared03.fact114 Shared03.fact199 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact920 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic68 _ _ _ Shared03.fact205 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact921 : ¬(T2Space (sp52)) :=
  propLogic68 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact922 : TopologyByExample.DSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact115 Shared03.fact200 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact923 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact121 Shared03.fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact924 : TopologyByExample.SoberSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact111 Shared03.fact208 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact925 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic67 _ _ _ Shared03.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact926 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact119 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact927 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact928 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact100 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact929 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact112 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact930 : ¬(CompactSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact931 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact932 : ¬(PrespectralSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact933 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact107 Shared03.fact189 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact934 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic67 _ _ _ Shared03.fact117 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact935 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic68 _ _ _ Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact936 : ¬(Finite (sp52)) :=
  propLogic67 _ _ _ Shared03.fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact937 : Countable (sp52) :=
  propLogic76 _ _ _ Shared03.fact113 Shared03.fact198 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact938 : ¬(FirstCountableTopology (sp52)) :=
  propLogic68 _ _ _ Shared03.fact204 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact939 : ¬(SecondCountableTopology (sp52)) :=
  propLogic68 _ _ _ Shared03.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact940 : BaireSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact103 Shared03.fact187 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact941 : T0Space (sp52) :=
  propLogic76 _ _ _ Shared03.fact120 Shared03.fact211 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact942 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic43 _ _ fact220 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact943 : ¬(T1Space (sp5)) :=
  have _h2034 : Nonempty (sp17) := condition319
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp17)))
private theorem fact944 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2037 : Nonempty (sp17) := condition319
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp17)))
private theorem fact945 : ¬(T2Space (sp5)) :=
  have _h2040 : Nonempty (sp17) := condition319
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp17)))
private theorem fact946 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic43 _ _ fact224 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact947 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic43 _ _ fact225 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact948 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic43 _ _ fact226 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact949 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic96 _ _ fact227 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact950 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic97 _ _ _ fact228 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact951 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic43 _ _ fact229 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact952 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic43 _ _ fact230 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact953 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic44 _ _ fact231 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact954 : ¬(CompactSpace (sp5)) :=
  propLogic43 _ _ fact232 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact955 : LocallyCompactSpace (sp5) :=
  propLogic44 _ _ fact233 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact956 : ¬(PrespectralSpace (sp5)) :=
  propLogic43 _ _ fact234 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact957 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic43 _ _ fact235 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact958 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ fact236 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact959 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2069 : Nonempty (sp17) := condition319
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact960 : ¬(Finite (sp5)) :=
  propLogic43 _ _ fact238 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact961 : ¬(Countable (sp5)) :=
  propLogic43 _ _ fact239 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact962 : FirstCountableTopology (sp5) :=
  propLogic44 _ _ fact240 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact963 : ¬(SecondCountableTopology (sp5)) :=
  propLogic43 _ _ fact241 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact964 : BaireSpace (sp5) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact965 : T0Space (sp5) :=
  propLogic44 _ _ fact243 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact966 : TopologyByExample.TDSpace (sp12) :=
  propLogic44 _ _ fact293 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition967 : Nonempty (sp33) := by
  have h2087 : Nonempty TopologyByExample.LongRay := condition318
  let : Nonempty TopologyByExample.LongRay := h2087
  have h2086 : Nonempty (sp33) := inferInstance
  exact h2086
private theorem fact968 : ¬(T1Space (sp12)) :=
  have _h2088 : Nonempty (sp33) := condition967
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact969 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2091 : Nonempty (sp33) := condition967
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact970 : ¬(T2Space (sp12)) :=
  have _h2094 : Nonempty (sp33) := condition967
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact971 : TopologyByExample.DSpace (sp12) :=
  propLogic44 _ _ fact297 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact972 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic43 _ _ fact298 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact973 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic43 _ _ fact299 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact974 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic96 _ _ fact300 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact975 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact301 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact976 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic43 _ _ fact302 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact977 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic43 _ _ fact303 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact978 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic44 _ _ fact304 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact979 : ¬(CompactSpace (sp12)) :=
  propLogic43 _ _ fact305 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact980 : LocallyCompactSpace (sp12) :=
  propLogic44 _ _ fact306 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact981 : ¬(PrespectralSpace (sp12)) :=
  propLogic43 _ _ fact307 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact982 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic43 _ _ fact308 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact983 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic43 _ _ fact309 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact984 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2123 : Nonempty (sp33) := condition967
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact985 : ¬(Finite (sp12)) :=
  propLogic43 _ _ fact311 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact986 : ¬(Countable (sp12)) :=
  propLogic43 _ _ fact312 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact987 : FirstCountableTopology (sp12) :=
  propLogic44 _ _ fact313 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact988 : ¬(SecondCountableTopology (sp12)) :=
  propLogic43 _ _ fact314 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact989 : BaireSpace (sp12) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact990 : T0Space (sp12) :=
  propLogic44 _ _ fact316 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact991 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic68 _ _ _ Shared03.fact640 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(T1Space (sp27)) :=
  propLogic68 _ _ _ Shared03.fact644 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic68 _ _ _ Shared03.fact633 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : ¬(T2Space (sp27)) :=
  propLogic68 _ _ _ Shared03.fact646 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : TopologyByExample.DSpace (sp27) :=
  propLogic76 _ _ _ fact272 Shared03.fact627 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : TopologyByExample.WellFilteredSpace TopologyByExample.LongRay :=
  propLogic4 _ _ Shared03.fact73 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact997 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic76 _ _ _ fact996 Shared03.fact647 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : TopologyByExample.SoberSpace TopologyByExample.LongRay :=
  propLogic3 _ _ Shared03.fact67 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.LongRay)))
private theorem fact999 : TopologyByExample.SoberSpace (sp27) :=
  propLogic76 _ _ _ fact998 Shared03.fact639 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic67 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic67 _ _ _ Shared03.fact94 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic67 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic67 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact87 Shared03.fact625 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(CompactSpace (sp27)) :=
  propLogic67 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : LocallyCompactSpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact86 Shared03.fact634 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(PrespectralSpace (sp27)) :=
  propLogic67 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic68 _ _ _ Shared03.fact619 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic67 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic67 _ _ _ Shared03.fact77 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(Finite (sp27)) :=
  propLogic67 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : ¬(Countable (sp27)) :=
  propLogic67 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : FirstCountableTopology (sp27) :=
  propLogic76 _ _ _ Shared03.fact92 Shared03.fact630 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : ¬(SecondCountableTopology (sp27)) :=
  propLogic67 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact1016 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact1015 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1017 : BaireSpace TopologyByExample.LongRay :=
  propLogic15 _ _ _ fact1016 Shared03.fact85 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1018 : BaireSpace (sp27) :=
  propLogic76 _ _ _ fact1017 Shared03.fact612 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : T0Space (sp27) :=
  propLogic76 _ _ _ Shared03.fact96 Shared03.fact642 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1020 : TopologyByExample.TDSpace (sp47) :=
  propLogic15 _ _ _ Shared03.fact80 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1021 : ¬(T1Space (sp47)) :=
  have _h2196 : Nonempty TopologyByExample.LongRay := condition318
  have _h2197 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic46 _ _ _ Shared02.fact322 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1022 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h2200 : Nonempty TopologyByExample.LongRay := condition318
  have _h2201 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic81 _ _ _ Shared02.fact316 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1023 : ¬(T2Space (sp47)) :=
  have _h2204 : Nonempty TopologyByExample.LongRay := condition318
  have _h2205 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic46 _ _ _ Shared02.fact323 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1024 : TopologyByExample.DSpace (sp47) :=
  propLogic15 _ _ _ fact272 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1025 : TopologyByExample.SoberSpace (sp47) :=
  propLogic15 _ _ _ fact998 Shared03.fact381 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1026 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic4 _ _ fact1025 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact1027 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h2214 : Nonempty TopologyByExample.LongRay := condition318
  have _h2215 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact72 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1028 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h2218 : Nonempty TopologyByExample.LongRay := condition318
  have _h2219 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic58 _ _ _ _ _ Shared03.fact94 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1029 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h2222 : Nonempty TopologyByExample.LongRay := condition318
  have _h2223 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact79 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1030 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h2226 : Nonempty TopologyByExample.LongRay := condition318
  have _h2227 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact81 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1031 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic15 _ _ _ Shared03.fact87 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1032 : ¬(CompactSpace (sp47)) :=
  have _h2232 : Nonempty TopologyByExample.LongRay := condition318
  have _h2233 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact83 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1033 : LocallyCompactSpace (sp47) :=
  propLogic15 _ _ _ Shared03.fact86 Shared03.fact377 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1034 : ¬(PrespectralSpace (sp47)) :=
  have _h2238 : Nonempty TopologyByExample.LongRay := condition318
  have _h2239 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact78 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1035 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h2242 : Nonempty TopologyByExample.LongRay := condition318
  have _h2243 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic61 _ _ _ _ _ Shared03.fact386 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1036 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h2246 : Nonempty TopologyByExample.LongRay := condition318
  have _h2247 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact93 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1037 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2250 : Nonempty TopologyByExample.LongRay := condition318
  have _h2251 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact77 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1038 : ¬(Finite (sp47)) :=
  have _h2254 : Nonempty TopologyByExample.LongRay := condition318
  have _h2255 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact91 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1039 : ¬(Countable (sp47)) :=
  have _h2258 : Nonempty TopologyByExample.LongRay := condition318
  have _h2259 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact90 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1040 : FirstCountableTopology (sp47) :=
  propLogic15 _ _ _ Shared03.fact92 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1041 : ¬(SecondCountableTopology (sp47)) :=
  have _h2264 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic40 _ _ Shared03.fact95 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1042 : BaireSpace (sp47) :=
  have _h2267 : Nonempty TopologyByExample.LongRay := condition318
  have _h2268 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic60 _ _ _ _ _ _ _ fact1017 Shared03.fact377 Shared03.fact382 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1043 : T0Space (sp47) :=
  propLogic15 _ _ _ Shared03.fact96 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1044 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic38 _ _ fact317 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact1045 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic38 _ _ fact323 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1046 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1045 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1047 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic38 _ _ fact334 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1048 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1047 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1049 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp8)))
private theorem fact1050 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h2287 : Nonempty (sp17) := condition319
  propLogic45 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp17)))
private theorem fact1051 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic40 _ _ fact1050 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp8)))
private theorem fact1052 : ¬(T2Space (sp1)) :=
  propLogic21 _ _ _ fact1049 fact1051 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1053 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic38 _ _ fact324 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1054 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic38 _ _ fact325 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1055 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic40 _ _ fact326 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ fact327 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1057 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic38 _ _ fact328 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1058 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic38 _ _ fact329 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1059 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic37 _ _ fact330 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1060 : CompactSpace (sp1) :=
  propLogic37 _ _ fact331 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1061 : LocallyCompactSpace (sp1) :=
  propLogic37 _ _ fact332 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1062 : ¬(PrespectralSpace (sp1)) :=
  propLogic38 _ _ fact333 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1063 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic38 _ _ fact335 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1064 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic21 _ _ _ fact1061 fact1062 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp1)))
private theorem fact1065 : ¬(Finite (sp1)) :=
  propLogic38 _ _ fact337 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1066 : ¬(Countable (sp1)) :=
  propLogic38 _ _ fact338 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1067 : FirstCountableTopology (sp1) :=
  propLogic37 _ _ fact339 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1068 : ¬(SecondCountableTopology (sp1)) :=
  propLogic38 _ _ fact340 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1069 : BaireSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1070 : T0Space (sp1) :=
  propLogic37 _ _ fact342 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1071 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic43 _ _ fact343 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact1072 : ¬(T1Space (sp28)) :=
  have _h2330 : Nonempty (sp56) := condition440
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1073 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2333 : Nonempty (sp56) := condition440
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1074 : ¬(T2Space (sp28)) :=
  have _h2336 : Nonempty (sp56) := condition440
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1075 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic43 _ _ fact347 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1076 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic43 _ _ fact348 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1077 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic43 _ _ fact349 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1078 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic96 _ _ fact350 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1079 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic97 _ _ _ fact351 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1080 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic43 _ _ fact352 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1081 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic43 _ _ fact353 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1082 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic44 _ _ fact354 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1083 : ¬(CompactSpace (sp28)) :=
  propLogic43 _ _ fact355 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1084 : LocallyCompactSpace (sp28) :=
  propLogic44 _ _ fact356 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1085 : ¬(PrespectralSpace (sp28)) :=
  propLogic43 _ _ fact357 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1086 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic44 _ _ fact358 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1087 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic43 _ _ fact359 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1088 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2365 : Nonempty (sp56) := condition440
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1089 : ¬(Finite (sp28)) :=
  propLogic43 _ _ fact361 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1090 : ¬(Countable (sp28)) :=
  propLogic43 _ _ fact362 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1091 : FirstCountableTopology (sp28) :=
  propLogic44 _ _ fact363 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1092 : ¬(SecondCountableTopology (sp28)) :=
  propLogic43 _ _ fact364 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1093 : BaireSpace (sp28) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1094 : T0Space (sp28) :=
  propLogic44 _ _ fact366 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1095 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic43 _ _ fact367 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1096 : Nonempty (sp36) := by
  have h2383 : Nonempty TopologyByExample.LongRay := condition318
  let : Nonempty TopologyByExample.LongRay := h2383
  have h2382 : Nonempty (sp36) := inferInstance
  exact h2382
private theorem fact1097 : ¬(T1Space (sp13)) :=
  have _h2384 : Nonempty (sp36) := condition1096
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1098 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2387 : Nonempty (sp36) := condition1096
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1099 : ¬(T2Space (sp13)) :=
  have _h2390 : Nonempty (sp36) := condition1096
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1100 : TopologyByExample.DSpace (sp13) :=
  propLogic44 _ _ fact371 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1101 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic43 _ _ fact372 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1102 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic43 _ _ fact373 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1103 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic96 _ _ fact374 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1104 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic97 _ _ _ fact375 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1105 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic43 _ _ fact376 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1106 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic43 _ _ fact377 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1107 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic44 _ _ fact378 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1108 : ¬(CompactSpace (sp13)) :=
  propLogic43 _ _ fact379 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1109 : LocallyCompactSpace (sp13) :=
  propLogic44 _ _ fact380 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1110 : ¬(PrespectralSpace (sp13)) :=
  propLogic43 _ _ fact381 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1111 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic44 _ _ fact382 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1112 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ fact383 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1113 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2419 : Nonempty (sp36) := condition1096
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1114 : ¬(Finite (sp13)) :=
  propLogic43 _ _ fact385 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1115 : ¬(Countable (sp13)) :=
  propLogic43 _ _ fact386 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1116 : FirstCountableTopology (sp13) :=
  propLogic44 _ _ fact387 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1117 : ¬(SecondCountableTopology (sp13)) :=
  propLogic43 _ _ fact388 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1118 : BaireSpace (sp13) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1119 : T0Space (sp13) :=
  propLogic44 _ _ fact390 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1120 : TopologyByExample.TDSpace (sp38) :=
  propLogic44 _ _ fact415 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1121 : ¬(T1Space (sp38)) :=
  have _h2436 : Nonempty (sp64) := condition465
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2439 : Nonempty (sp64) := condition465
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1123 : ¬(T2Space (sp38)) :=
  have _h2442 : Nonempty (sp64) := condition465
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1124 : TopologyByExample.DSpace (sp38) :=
  propLogic44 _ _ fact419 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1125 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic43 _ _ fact420 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1126 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic43 _ _ fact421 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1127 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic96 _ _ fact422 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1128 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic97 _ _ _ fact423 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1129 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic43 _ _ fact424 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1130 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic43 _ _ fact425 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1131 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic44 _ _ fact426 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1132 : ¬(CompactSpace (sp38)) :=
  propLogic43 _ _ fact427 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1133 : LocallyCompactSpace (sp38) :=
  propLogic44 _ _ fact428 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1134 : ¬(PrespectralSpace (sp38)) :=
  propLogic43 _ _ fact429 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1135 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic44 _ _ fact430 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1136 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic43 _ _ fact431 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1137 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2471 : Nonempty (sp64) := condition465
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1138 : ¬(Finite (sp38)) :=
  propLogic43 _ _ fact433 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1139 : ¬(Countable (sp38)) :=
  propLogic43 _ _ fact434 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1140 : FirstCountableTopology (sp38) :=
  propLogic44 _ _ fact435 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1141 : ¬(SecondCountableTopology (sp38)) :=
  propLogic43 _ _ fact436 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1142 : BaireSpace (sp38) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1143 : T0Space (sp38) :=
  propLogic44 _ _ fact438 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1144 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic46 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1145 : ¬(T1Space (sp55)) :=
  propLogic46 _ _ _ Shared03.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1146 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic46 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1147 : ¬(T2Space (sp55)) :=
  propLogic46 _ _ _ Shared03.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1148 : TopologyByExample.DSpace (sp55) :=
  propLogic47 _ _ _ fact272 Shared03.fact347 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1149 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic47 _ _ _ fact996 Shared03.fact349 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1150 : TopologyByExample.SoberSpace (sp55) :=
  propLogic47 _ _ _ fact998 Shared03.fact348 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1151 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic48 _ _ _ Shared03.fact72 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1152 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact94 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1153 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact79 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1154 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact81 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1155 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact87 Shared03.fact360 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1156 : ¬(CompactSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1157 : LocallyCompactSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact86 Shared03.fact346 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1158 : ¬(PrespectralSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact78 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1159 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic47 _ _ _ Shared03.fact82 Shared03.fact787 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1160 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1161 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact77 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1162 : ¬(Finite (sp55)) :=
  propLogic48 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1163 : ¬(Countable (sp55)) :=
  propLogic48 _ _ _ Shared03.fact90 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1164 : FirstCountableTopology (sp55) :=
  propLogic47 _ _ _ Shared03.fact92 Shared03.fact365 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : ¬(SecondCountableTopology (sp55)) :=
  propLogic48 _ _ _ Shared03.fact95 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : BaireSpace (sp55) :=
  propLogic47 _ _ _ fact1017 Shared03.fact823 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : T0Space (sp55) :=
  propLogic47 _ _ _ Shared03.fact96 Shared03.fact372 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : TopologyByExample.TDSpace (sp59) :=
  propLogic37 _ _ Shared03.fact80 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1169 : ¬(T1Space (sp59)) :=
  have _h2536 : Nonempty TopologyByExample.LongRay := condition318
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1170 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2539 : Nonempty TopologyByExample.LongRay := condition318
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1171 : ¬(T2Space (sp59)) :=
  have _h2542 : Nonempty TopologyByExample.LongRay := condition318
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1172 : TopologyByExample.DSpace (sp59) :=
  propLogic37 _ _ fact272 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1173 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic37 _ _ fact996 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1174 : TopologyByExample.SoberSpace (sp59) :=
  propLogic37 _ _ fact998 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1175 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic40 _ _ Shared03.fact72 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1176 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic98 _ _ _ Shared03.fact94 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1177 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic38 _ _ Shared03.fact79 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1178 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic38 _ _ Shared03.fact81 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1179 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic37 _ _ Shared03.fact87 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1180 : ¬(CompactSpace (sp59)) :=
  propLogic38 _ _ Shared03.fact83 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1181 : LocallyCompactSpace (sp59) :=
  propLogic37 _ _ Shared03.fact86 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1182 : ¬(PrespectralSpace (sp59)) :=
  propLogic38 _ _ Shared03.fact78 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1183 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic37 _ _ Shared03.fact82 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic38 _ _ Shared03.fact93 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1185 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2571 : Nonempty TopologyByExample.LongRay := condition318
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1186 : ¬(Finite (sp59)) :=
  propLogic38 _ _ Shared03.fact91 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1187 : ¬(Countable (sp59)) :=
  propLogic38 _ _ Shared03.fact90 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1188 : FirstCountableTopology (sp59) :=
  propLogic37 _ _ Shared03.fact92 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1189 : ¬(SecondCountableTopology (sp59)) :=
  propLogic38 _ _ Shared03.fact95 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1190 : BaireSpace (sp59) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1191 : T0Space (sp59) :=
  propLogic37 _ _ Shared03.fact96 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1192 : TopologyByExample.TDSpace (sp62) :=
  propLogic44 _ _ Shared03.fact80 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1193 : ¬(T1Space (sp62)) :=
  have _h2588 : Nonempty TopologyByExample.LongRay := condition318
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2591 : Nonempty TopologyByExample.LongRay := condition318
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1195 : ¬(T2Space (sp62)) :=
  have _h2594 : Nonempty TopologyByExample.LongRay := condition318
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1196 : TopologyByExample.DSpace (sp62) :=
  propLogic44 _ _ fact272 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1197 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic44 _ _ fact996 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1198 : TopologyByExample.SoberSpace (sp62) :=
  propLogic44 _ _ fact998 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1199 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic43 _ _ Shared03.fact72 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1200 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic43 _ _ Shared03.fact94 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1201 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic43 _ _ Shared03.fact79 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1202 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic43 _ _ Shared03.fact81 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1203 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic44 _ _ Shared03.fact87 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1204 : CompactSpace (sp62) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1205 : LocallyCompactSpace (sp62) :=
  propLogic44 _ _ Shared03.fact86 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1206 : ¬(PrespectralSpace (sp62)) :=
  propLogic43 _ _ Shared03.fact78 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1207 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic44 _ _ Shared03.fact82 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1208 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic43 _ _ Shared03.fact93 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1209 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2623 : Nonempty TopologyByExample.LongRay := condition318
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1210 : ¬(Finite (sp62)) :=
  propLogic43 _ _ Shared03.fact91 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1211 : ¬(Countable (sp62)) :=
  propLogic43 _ _ Shared03.fact90 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1212 : FirstCountableTopology (sp62) :=
  propLogic44 _ _ Shared03.fact92 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1213 : ¬(SecondCountableTopology (sp62)) :=
  propLogic43 _ _ Shared03.fact95 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1214 : BaireSpace (sp62) :=
  propLogic44 _ _ fact1017 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1215 : T0Space (sp62) :=
  propLogic44 _ _ Shared03.fact96 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1216 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
private theorem fact1217 : T2Space TopologyByExample.MichaelLine :=
  propLogic3 _ _ fact1216 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
private theorem fact1218 : T1Space TopologyByExample.MichaelLine :=
  propLogic3 _ _ fact1217 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
private theorem fact1219 : TopologyByExample.TDSpace TopologyByExample.MichaelLine :=
  propLogic3 _ _ fact1218 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MichaelLine)))
private theorem fact1220 : TopologyByExample.KCSpace TopologyByExample.MichaelLine :=
  propLogic3 _ _ fact1217 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MichaelLine)))
private theorem fact1221 : TopologyByExample.DSpace TopologyByExample.MichaelLine :=
  propLogic3 _ _ fact1218 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact1222 : TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine :=
  propLogic4 _ _ fact1220 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MichaelLine)))
private theorem fact1223 : TopologyByExample.SoberSpace TopologyByExample.MichaelLine :=
  propLogic3 _ _ fact1217 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MichaelLine)))
private theorem fact1224 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
private theorem fact1225 : ¬(LocallyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1224 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1226 : ¬(AlexandrovDiscrete TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1225 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1227 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine) :=
  propLogic10 _ _ _ fact1219 fact1226 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MichaelLine)))
private theorem fact1228 : ¬(TopologyByExample.CSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1225 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1229 : ¬(TopologyByExample.BSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1228 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact1230 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine) :=
  propLogic9 _ _ _ fact1223 fact1225 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1231 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1224 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1232 : ¬(PrespectralSpace TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1225 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1233 : TopologyByExample.CoherentSpace TopologyByExample.MichaelLine :=
  propLogic3 _ _ fact1220 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MichaelLine)))
private theorem fact1234 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact1231 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact1235 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
private theorem fact1236 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MichaelLine) := TopologyByExample.HomeoGroups.michaelLine_not_compactOpenHomeoGroup
private theorem fact1237 : ¬(Finite TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact1236 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.MichaelLine)))
private theorem fact1238 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
private theorem fact1239 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact1238 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
private theorem fact1240 : ¬(Countable TopologyByExample.MichaelLine) :=
  propLogic0 _ _ fact1239 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact1241 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
private theorem fact1242 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact1239 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact1243 : BaireSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instBaireSpace
private theorem fact1244 : T0Space TopologyByExample.MichaelLine :=
  propLogic3 _ _ fact1218 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
private theorem fact1245 : TopologyByExample.TDSpace (sp49) :=
  propLogic16 _ _ _ Shared03.fact118 Shared03.fact270 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1246 : T1Space (sp49) :=
  propLogic16 _ _ _ Shared03.fact114 Shared03.fact215 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1247 : Nonempty TopologyByExample.MetricFan := by
  have h2686 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h2686
private theorem fact1248 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2687 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2688 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic71 _ _ _ Shared03.fact484 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1249 : ¬(T2Space (sp49)) :=
  have _h2691 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2692 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact488 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1250 : TopologyByExample.DSpace (sp49) :=
  propLogic16 _ _ _ Shared03.fact115 Shared03.fact243 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1251 : TopologyByExample.SoberSpace (sp49) :=
  propLogic16 _ _ _ Shared03.fact111 Shared03.fact341 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1252 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic4 _ _ fact1251 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2701 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2702 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact218 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1254 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2705 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2706 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic73 _ _ _ _ _ Shared03.fact260 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2709 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2710 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact224 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2713 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2714 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact223 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1257 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  have _h2717 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2718 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic67 _ _ _ Shared03.fact112 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1258 : ¬(CompactSpace (sp49)) :=
  have _h2721 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2722 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic67 _ _ _ Shared03.fact109 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1259 : ¬(LocallyCompactSpace (sp49)) :=
  have _h2725 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2726 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic100 _ _ _ Shared03.fact97 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1260 : ¬(PrespectralSpace (sp49)) :=
  have _h2729 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2730 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic67 _ _ _ Shared03.fact110 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1261 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h2733 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2734 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic66 _ _ _ _ _ Shared03.fact236 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2737 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2738 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact257 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1263 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2741 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2742 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact216 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1264 : ¬(Finite (sp49)) :=
  have _h2745 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2746 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact246 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1265 : ¬(Countable (sp49)) :=
  have _h2749 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2750 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic68 _ _ _ Shared03.fact239 («conditional_rule.product-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1266 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic3 _ _ Shared03.fact104 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1267 : FirstCountableTopology (sp49) :=
  propLogic16 _ _ _ fact1266 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1268 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic20 _ _ _ Shared03.fact113 fact1266 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1269 : SecondCountableTopology (sp49) :=
  propLogic16 _ _ _ fact1268 Shared03.fact251 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1270 : BaireSpace (sp49) :=
  have _h2761 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2762 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  propLogic79 _ _ _ _ _ _ _ Shared03.fact103 Shared03.fact340 Shared03.fact342 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1271 : T0Space (sp49) :=
  propLogic16 _ _ _ Shared03.fact120 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1272 : TopologyByExample.TDSpace (sp18) :=
  propLogic44 _ _ fact1245 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1273 : Nonempty (sp49) := by
  have h2770 : Nonempty TopologyByExample.MetricFan := condition1247
  let : Nonempty TopologyByExample.MetricFan := h2770
  have h2771 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition612
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2771
  have h2769 : Nonempty (sp49) := inferInstance
  exact h2769
private theorem fact1274 : ¬(T1Space (sp18)) :=
  have _h2772 : Nonempty (sp49) := condition1273
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact1275 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2775 : Nonempty (sp49) := condition1273
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact1276 : ¬(T2Space (sp18)) :=
  have _h2778 : Nonempty (sp49) := condition1273
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact1277 : TopologyByExample.DSpace (sp18) :=
  propLogic44 _ _ fact1250 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact1278 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic44 _ _ fact1252 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact1279 : TopologyByExample.SoberSpace (sp18) :=
  propLogic44 _ _ fact1251 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact1280 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic43 _ _ fact1253 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact1281 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic43 _ _ fact1254 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact1282 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic43 _ _ fact1255 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact1283 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic43 _ _ fact1256 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact1284 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic43 _ _ fact1257 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact1285 : CompactSpace (sp18) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact1286 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic43 _ _ fact1259 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact1287 : ¬(PrespectralSpace (sp18)) :=
  propLogic43 _ _ fact1260 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact1288 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic43 _ _ fact1261 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact1289 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic43 _ _ fact1262 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact1290 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2807 : Nonempty (sp49) := condition1273
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1291 : ¬(Finite (sp18)) :=
  propLogic43 _ _ fact1264 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact1292 : ¬(Countable (sp18)) :=
  propLogic43 _ _ fact1265 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact1293 : FirstCountableTopology (sp18) :=
  propLogic44 _ _ fact1267 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact1294 : SecondCountableTopology (sp18) :=
  propLogic44 _ _ fact1269 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact1295 : BaireSpace (sp18) :=
  propLogic44 _ _ fact1270 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact1296 : T0Space (sp18) :=
  propLogic44 _ _ fact1271 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact1297 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact1165 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1298 : ¬(T1Space (sp4)) :=
  propLogic68 _ _ _ Shared00.fact1169 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1299 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact1156 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1300 : ¬(T2Space (sp4)) :=
  propLogic68 _ _ _ Shared00.fact1171 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1301 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact1148 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1302 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact1172 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1303 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact1163 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1304 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic67 _ _ _ Shared03.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1305 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact119 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1306 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1307 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact100 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1308 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact112 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1309 : ¬(CompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1310 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1311 : ¬(PrespectralSpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1312 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact1143 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1313 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact117 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1314 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact1175 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1315 : ¬(Finite (sp4)) :=
  propLogic67 _ _ _ Shared03.fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1316 : Countable (sp4) :=
  propLogic76 _ _ _ Shared03.fact113 Shared00.fact1146 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1317 : FirstCountableTopology (sp4) :=
  propLogic76 _ _ _ fact1266 Shared00.fact1152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1318 : SecondCountableTopology (sp4) :=
  propLogic76 _ _ _ fact1268 Shared00.fact1159 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1319 : BaireSpace (sp4) :=
  propLogic76 _ _ _ Shared03.fact103 Shared00.fact1141 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1320 : T0Space (sp4) :=
  propLogic76 _ _ _ Shared03.fact120 Shared00.fact1167 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1321 : TopologyByExample.TDSpace (sp14) :=
  propLogic93 _ _ _ Shared03.fact118 Shared03.fact412 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1322 : ¬(T1Space (sp14)) :=
  propLogic94 _ _ _ Shared03.fact415 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1323 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic94 _ _ _ Shared03.fact404 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1324 : ¬(T2Space (sp14)) :=
  propLogic94 _ _ _ Shared03.fact417 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1325 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic94 _ _ _ Shared03.fact398 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1326 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic94 _ _ _ Shared03.fact418 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1327 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic94 _ _ _ Shared03.fact408 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1328 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic95 _ _ _ Shared03.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1329 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact119 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1330 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1331 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact100 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1332 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact112 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1333 : ¬(CompactSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1334 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1335 : ¬(PrespectralSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1336 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic94 _ _ _ Shared03.fact387 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1337 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic95 _ _ _ Shared03.fact117 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1338 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic94 _ _ _ Shared03.fact426 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1339 : ¬(Finite (sp14)) :=
  propLogic95 _ _ _ Shared03.fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1340 : Countable (sp14) :=
  propLogic93 _ _ _ Shared03.fact113 Shared03.fact396 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1341 : FirstCountableTopology (sp14) :=
  propLogic93 _ _ _ fact1266 Shared03.fact401 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1342 : SecondCountableTopology (sp14) :=
  propLogic93 _ _ _ fact1268 Shared03.fact406 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1343 : BaireSpace (sp14) :=
  propLogic93 _ _ _ Shared03.fact103 Shared03.fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1344 : T0Space (sp14) :=
  propLogic93 _ _ _ Shared03.fact120 Shared03.fact413 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1345 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic68 _ _ _ Shared02.fact986 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1346 : ¬(T1Space (sp19)) :=
  propLogic68 _ _ _ Shared01.fact610 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1347 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic68 _ _ _ Shared01.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1348 : ¬(T2Space (sp19)) :=
  propLogic68 _ _ _ Shared01.fact612 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1349 : TopologyByExample.DSpace (sp19) :=
  propLogic76 _ _ _ Shared03.fact115 Shared02.fact979 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1350 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic76 _ _ _ Shared03.fact121 Shared01.fact613 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1351 : TopologyByExample.SoberSpace (sp19) :=
  propLogic76 _ _ _ Shared03.fact111 Shared01.fact606 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1352 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic67 _ _ _ Shared03.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1353 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact119 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1354 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1355 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact100 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1356 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact112 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1357 : ¬(CompactSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1358 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1359 : ¬(PrespectralSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1360 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic68 _ _ _ Shared02.fact953 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1361 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact117 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1362 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic68 _ _ _ Shared01.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1363 : ¬(Finite (sp19)) :=
  propLogic67 _ _ _ Shared03.fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1364 : Countable (sp19) :=
  propLogic76 _ _ _ Shared03.fact113 Shared02.fact966 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1365 : FirstCountableTopology (sp19) :=
  propLogic76 _ _ _ fact1266 Shared02.fact972 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1366 : SecondCountableTopology (sp19) :=
  propLogic76 _ _ _ fact1268 Shared02.fact983 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1367 : BaireSpace (sp19) :=
  propLogic76 _ _ _ Shared03.fact103 Shared01.fact577 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1368 : T0Space (sp19) :=
  propLogic76 _ _ _ Shared03.fact120 Shared02.fact990 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1369 : TopologyByExample.TDSpace (sp46) :=
  propLogic15 _ _ _ Shared03.fact118 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1370 : ¬(T1Space (sp46)) :=
  have _h2968 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2969 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic46 _ _ _ Shared02.fact322 («conditional_rule.product-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1371 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2972 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2973 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic81 _ _ _ Shared02.fact316 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1372 : ¬(T2Space (sp46)) :=
  have _h2976 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2977 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic46 _ _ _ Shared02.fact323 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1373 : TopologyByExample.DSpace (sp46) :=
  propLogic15 _ _ _ Shared03.fact115 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1374 : TopologyByExample.SoberSpace (sp46) :=
  propLogic15 _ _ _ Shared03.fact111 Shared03.fact381 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1375 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic4 _ _ fact1374 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp46)))
private theorem fact1376 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h2986 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2987 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact98 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1377 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h2990 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2991 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic58 _ _ _ _ _ Shared03.fact119 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h2994 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2995 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact101 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1379 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h2998 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h2999 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact100 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1380 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  have _h3002 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h3003 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact112 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1381 : ¬(CompactSpace (sp46)) :=
  have _h3006 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h3007 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact109 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1382 : ¬(LocallyCompactSpace (sp46)) :=
  have _h3010 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h3011 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic57 _ _ _ Shared03.fact97 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1383 : ¬(PrespectralSpace (sp46)) :=
  have _h3014 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h3015 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact110 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1384 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h3018 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h3019 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic61 _ _ _ _ _ Shared03.fact386 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1385 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h3022 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h3023 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact117 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1386 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h3026 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h3027 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic46 _ _ _ Shared02.fact326 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1387 : ¬(Finite (sp46)) :=
  have _h3030 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h3031 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic48 _ _ _ Shared03.fact116 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1388 : Countable (sp46) :=
  propLogic15 _ _ _ Shared03.fact113 Shared03.fact395 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1389 : FirstCountableTopology (sp46) :=
  propLogic15 _ _ _ fact1266 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1390 : SecondCountableTopology (sp46) :=
  propLogic15 _ _ _ fact1268 Shared03.fact405 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1391 : BaireSpace (sp46) :=
  have _h3040 : Nonempty TopologyByExample.MetricFan := condition1247
  have _h3041 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition586
  propLogic60 _ _ _ _ _ _ _ Shared03.fact103 Shared03.fact377 Shared03.fact382 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1392 : T0Space (sp46) :=
  propLogic15 _ _ _ Shared03.fact120 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1393 : TopologyByExample.TDSpace (sp54) :=
  propLogic47 _ _ _ Shared03.fact118 Shared03.fact655 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1394 : T1Space (sp54) :=
  propLogic47 _ _ _ Shared03.fact114 Shared03.fact648 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1395 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic46 _ _ _ Shared03.fact1054 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1396 : ¬(T2Space (sp54)) :=
  propLogic46 _ _ _ Shared03.fact1057 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1397 : TopologyByExample.DSpace (sp54) :=
  propLogic47 _ _ _ Shared03.fact115 Shared03.fact1053 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1398 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic47 _ _ _ Shared03.fact121 Shared03.fact1059 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1399 : TopologyByExample.SoberSpace (sp54) :=
  propLogic47 _ _ _ Shared03.fact111 Shared03.fact1056 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1400 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic48 _ _ _ Shared03.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1401 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact119 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1402 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1403 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact100 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1404 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact112 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1405 : ¬(CompactSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1406 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1407 : ¬(PrespectralSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1408 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic46 _ _ _ Shared03.fact662 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact117 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic46 _ _ _ Shared03.fact1060 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1411 : ¬(Finite (sp54)) :=
  propLogic48 _ _ _ Shared03.fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1412 : Countable (sp54) :=
  propLogic47 _ _ _ Shared03.fact113 Shared03.fact679 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1413 : FirstCountableTopology (sp54) :=
  propLogic47 _ _ _ fact1266 Shared03.fact684 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1414 : SecondCountableTopology (sp54) :=
  propLogic47 _ _ _ fact1268 Shared03.fact677 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1415 : BaireSpace (sp54) :=
  propLogic47 _ _ _ Shared03.fact103 Shared03.fact1052 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1416 : T0Space (sp54) :=
  propLogic47 _ _ _ Shared03.fact120 Shared03.fact701 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1417 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic43 _ _ fact1297 («conditional_rule.open-extension-t-d» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1418 : Nonempty (sp4) := by
  have h3097 : Nonempty TopologyByExample.MetricFan := condition1247
  let : Nonempty TopologyByExample.MetricFan := h3097
  have h3096 : Nonempty (sp4) := inferInstance
  exact h3096
private theorem fact1419 : ¬(T1Space (sp0)) :=
  have _h3098 : Nonempty (sp4) := condition1418
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp4)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h3101 : Nonempty (sp4) := condition1418
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp4)))
private theorem fact1421 : ¬(T2Space (sp0)) :=
  have _h3104 : Nonempty (sp4) := condition1418
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp4)))
private theorem fact1422 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic43 _ _ fact1301 («conditional_rule.open-extension-d-space» (X := (sp4)))
private theorem fact1423 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic43 _ _ fact1302 («conditional_rule.open-extension-well-filtered» (X := (sp4)))
private theorem fact1424 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic43 _ _ fact1303 («conditional_rule.open-extension-sober» (X := (sp4)))
private theorem fact1425 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic43 _ _ fact1304 («conditional_rule.open-extension-alexandrov» (X := (sp4)))
private theorem fact1426 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic43 _ _ fact1305 («conditional_rule.open-extension-scott» (X := (sp4)))
private theorem fact1427 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic43 _ _ fact1306 («conditional_rule.open-extension-b-space» (X := (sp4)))
private theorem fact1428 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic43 _ _ fact1307 («conditional_rule.open-extension-c-space» (X := (sp4)))
private theorem fact1429 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic43 _ _ fact1308 («conditional_rule.open-extension-core-compact» (X := (sp4)))
private theorem fact1430 : CompactSpace (sp0) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp4)))
private theorem fact1431 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic43 _ _ fact1310 («conditional_rule.open-extension-locally-compact» (X := (sp4)))
private theorem fact1432 : ¬(PrespectralSpace (sp0)) :=
  propLogic43 _ _ fact1311 («conditional_rule.open-extension-compact-open-basis» (X := (sp4)))
private theorem fact1433 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic43 _ _ fact1312 («conditional_rule.open-extension-coherent» (X := (sp4)))
private theorem fact1434 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic43 _ _ fact1313 («conditional_rule.open-extension-noetherian» (X := (sp4)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h3133 : Nonempty (sp4) := condition1418
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact1436 : ¬(Finite (sp0)) :=
  propLogic43 _ _ fact1315 («conditional_rule.open-extension-finite» (X := (sp4)))
private theorem fact1437 : Countable (sp0) :=
  propLogic44 _ _ fact1316 («conditional_rule.open-extension-countable» (X := (sp4)))
private theorem fact1438 : FirstCountableTopology (sp0) :=
  propLogic44 _ _ fact1317 («conditional_rule.open-extension-first-countable» (X := (sp4)))
private theorem fact1439 : SecondCountableTopology (sp0) :=
  propLogic44 _ _ fact1318 («conditional_rule.open-extension-second-countable» (X := (sp4)))
private theorem fact1440 : BaireSpace (sp0) :=
  propLogic44 _ _ fact1319 («conditional_rule.open-extension-baire» (X := (sp4)))
private theorem fact1441 : T0Space (sp0) :=
  propLogic44 _ _ fact1320 («conditional_rule.open-extension-t0» (X := (sp4)))
private theorem fact1442 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (sp46)) :=
  propLogic44 _ _ fact1369 («conditional_rule.open-extension-t-d» (X := (sp46)))
private theorem fact1443 : TopologyByExample.TDSpace (sp3) :=
  propLogic47 _ _ _ Shared01.fact211 fact1442 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1444 : ¬(T1Space (sp3)) :=
  propLogic48 _ _ _ Shared03.fact890 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1445 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact874 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1446 : ¬(T2Space (sp3)) :=
  propLogic48 _ _ _ Shared03.fact892 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1447 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact831 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1448 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact840 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1449 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact841 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1450 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (sp46))) :=
  propLogic43 _ _ fact1376 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact1451 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic46 _ _ _ fact1450 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1452 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic43 _ _ fact1377 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact1453 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic46 _ _ _ fact1452 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1454 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic43 _ _ fact1378 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact1455 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic46 _ _ _ fact1454 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1456 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic43 _ _ fact1379 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact1457 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic46 _ _ _ fact1456 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1458 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic43 _ _ fact1380 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact1459 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic46 _ _ _ fact1458 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1460 : CompactSpace (TopologyByExample.OpenExtension (sp46)) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact1461 : CompactSpace (sp3) :=
  propLogic47 _ _ _ Shared03.fact958 fact1460 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1462 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic43 _ _ fact1382 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact1463 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic46 _ _ _ fact1462 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1464 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic43 _ _ fact1383 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact1465 : ¬(PrespectralSpace (sp3)) :=
  propLogic46 _ _ _ fact1464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1466 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic43 _ _ fact1384 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact1467 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic46 _ _ _ fact1466 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1468 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (sp46))) :=
  propLogic43 _ _ fact1385 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact1469 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic46 _ _ _ fact1468 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1470 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ Shared03.fact896 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1471 : ¬(Finite (sp3)) :=
  propLogic48 _ _ _ Shared03.fact870 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1472 : Countable (TopologyByExample.OpenExtension (sp46)) :=
  propLogic44 _ _ fact1388 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact1473 : Countable (sp3) :=
  propLogic47 _ _ _ Shared03.fact829 fact1472 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1474 : FirstCountableTopology (TopologyByExample.OpenExtension (sp46)) :=
  propLogic44 _ _ fact1389 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact1475 : FirstCountableTopology (sp3) :=
  propLogic47 _ _ _ Shared03.fact834 fact1474 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1476 : SecondCountableTopology (TopologyByExample.OpenExtension (sp46)) :=
  propLogic44 _ _ fact1390 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact1477 : SecondCountableTopology (sp3) :=
  propLogic47 _ _ _ Shared03.fact837 fact1476 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1478 : BaireSpace (TopologyByExample.OpenExtension (sp46)) :=
  propLogic44 _ _ fact1391 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact1479 : BaireSpace (sp3) :=
  propLogic47 _ _ _ Shared03.fact824 fact1478 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1480 : T0Space (TopologyByExample.OpenExtension (sp46)) :=
  propLogic44 _ _ fact1392 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact1481 : T0Space (sp3) :=
  propLogic47 _ _ _ Shared03.fact839 fact1480 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp46))))
private theorem fact1482 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic43 _ _ fact1345 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1483 : Nonempty (sp19) := by
  have h3231 : Nonempty TopologyByExample.MetricFan := condition1247
  let : Nonempty TopologyByExample.MetricFan := h3231
  have h3230 : Nonempty (sp19) := inferInstance
  exact h3230
private theorem fact1484 : ¬(T1Space (sp10)) :=
  have _h3232 : Nonempty (sp19) := condition1483
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact1485 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h3235 : Nonempty (sp19) := condition1483
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact1486 : ¬(T2Space (sp10)) :=
  have _h3238 : Nonempty (sp19) := condition1483
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact1487 : TopologyByExample.DSpace (sp10) :=
  propLogic44 _ _ fact1349 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact1488 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic44 _ _ fact1350 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact1489 : TopologyByExample.SoberSpace (sp10) :=
  propLogic44 _ _ fact1351 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact1490 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic43 _ _ fact1352 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact1491 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic43 _ _ fact1353 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact1492 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic43 _ _ fact1354 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact1493 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic43 _ _ fact1355 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact1494 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic43 _ _ fact1356 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact1495 : CompactSpace (sp10) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact1496 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic43 _ _ fact1358 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact1497 : ¬(PrespectralSpace (sp10)) :=
  propLogic43 _ _ fact1359 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact1498 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic43 _ _ fact1360 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact1499 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic43 _ _ fact1361 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact1500 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h3267 : Nonempty (sp19) := condition1483
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1501 : ¬(Finite (sp10)) :=
  propLogic43 _ _ fact1363 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact1502 : Countable (sp10) :=
  propLogic44 _ _ fact1364 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact1503 : FirstCountableTopology (sp10) :=
  propLogic44 _ _ fact1365 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact1504 : SecondCountableTopology (sp10) :=
  propLogic44 _ _ fact1366 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact1505 : BaireSpace (sp10) :=
  propLogic44 _ _ fact1367 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact1506 : T0Space (sp10) :=
  propLogic44 _ _ fact1368 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact1507 : TopologyByExample.TDSpace (sp23) :=
  propLogic44 _ _ fact1393 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1508 : Nonempty (sp54) := by
  have h3285 : Nonempty TopologyByExample.MetricFan := condition1247
  let : Nonempty TopologyByExample.MetricFan := h3285
  have h3284 : Nonempty (sp54) := inferInstance
  exact h3284
private theorem fact1509 : ¬(T1Space (sp23)) :=
  have _h3286 : Nonempty (sp54) := condition1508
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact1510 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h3289 : Nonempty (sp54) := condition1508
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact1511 : ¬(T2Space (sp23)) :=
  have _h3292 : Nonempty (sp54) := condition1508
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact1512 : TopologyByExample.DSpace (sp23) :=
  propLogic44 _ _ fact1397 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact1513 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic44 _ _ fact1398 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact1514 : TopologyByExample.SoberSpace (sp23) :=
  propLogic44 _ _ fact1399 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact1515 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic43 _ _ fact1400 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact1516 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic43 _ _ fact1401 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact1517 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic43 _ _ fact1402 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact1518 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic43 _ _ fact1403 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact1519 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic43 _ _ fact1404 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact1520 : CompactSpace (sp23) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact1521 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic43 _ _ fact1406 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact1522 : ¬(PrespectralSpace (sp23)) :=
  propLogic43 _ _ fact1407 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact1523 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic43 _ _ fact1408 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact1524 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic43 _ _ fact1409 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact1525 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3321 : Nonempty (sp54) := condition1508
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1526 : ¬(Finite (sp23)) :=
  propLogic43 _ _ fact1411 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact1527 : Countable (sp23) :=
  propLogic44 _ _ fact1412 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact1528 : FirstCountableTopology (sp23) :=
  propLogic44 _ _ fact1413 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact1529 : SecondCountableTopology (sp23) :=
  propLogic44 _ _ fact1414 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact1530 : BaireSpace (sp23) :=
  propLogic44 _ _ fact1415 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact1531 : T0Space (sp23) :=
  propLogic44 _ _ fact1416 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact1532 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact843 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1533 : ¬(T1Space (sp16)) :=
  propLogic68 _ _ _ Shared03.fact845 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1534 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact836 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1535 : ¬(T2Space (sp16)) :=
  propLogic68 _ _ _ Shared03.fact846 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1536 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact832 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1537 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact847 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1538 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact842 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1539 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic67 _ _ _ Shared03.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1540 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic67 _ _ _ Shared03.fact119 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1541 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic67 _ _ _ Shared03.fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1542 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic67 _ _ _ Shared03.fact100 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1543 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic67 _ _ _ Shared03.fact112 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1544 : ¬(CompactSpace (sp16)) :=
  propLogic67 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1545 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic67 _ _ _ Shared03.fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1546 : ¬(PrespectralSpace (sp16)) :=
  propLogic67 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1547 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact107 Shared03.fact828 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1548 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic67 _ _ _ Shared03.fact117 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1549 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact850 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1550 : ¬(Finite (sp16)) :=
  propLogic67 _ _ _ Shared03.fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1551 : Countable (sp16) :=
  propLogic76 _ _ _ Shared03.fact113 Shared03.fact830 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1552 : FirstCountableTopology (sp16) :=
  propLogic76 _ _ _ fact1266 Shared03.fact835 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1553 : SecondCountableTopology (sp16) :=
  propLogic76 _ _ _ fact1268 Shared03.fact838 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1554 : BaireSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact103 Shared03.fact825 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1555 : T0Space (sp16) :=
  propLogic76 _ _ _ Shared03.fact120 Shared03.fact844 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1556 : TopologyByExample.TDSpace (sp50) :=
  propLogic47 _ _ _ Shared03.fact118 Shared01.fact211 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1557 : ¬(T1Space (sp50)) :=
  propLogic46 _ _ _ Shared03.fact890 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1558 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic46 _ _ _ Shared03.fact874 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1559 : ¬(T2Space (sp50)) :=
  propLogic46 _ _ _ Shared03.fact892 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1560 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic46 _ _ _ Shared03.fact831 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1561 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic46 _ _ _ Shared03.fact840 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1562 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic46 _ _ _ Shared03.fact841 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1563 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic48 _ _ _ Shared03.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1564 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic48 _ _ _ Shared03.fact119 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1565 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic48 _ _ _ Shared03.fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1566 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic48 _ _ _ Shared03.fact100 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1567 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic48 _ _ _ Shared03.fact112 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1568 : ¬(CompactSpace (sp50)) :=
  propLogic48 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1569 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic48 _ _ _ Shared03.fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1570 : ¬(PrespectralSpace (sp50)) :=
  propLogic48 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1571 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic47 _ _ _ Shared03.fact107 Shared03.fact827 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1572 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic48 _ _ _ Shared03.fact117 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1573 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic46 _ _ _ Shared03.fact896 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1574 : ¬(Finite (sp50)) :=
  propLogic48 _ _ _ Shared03.fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1575 : Countable (sp50) :=
  propLogic47 _ _ _ Shared03.fact113 Shared03.fact829 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1576 : FirstCountableTopology (sp50) :=
  propLogic47 _ _ _ fact1266 Shared03.fact834 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1577 : SecondCountableTopology (sp50) :=
  propLogic47 _ _ _ fact1268 Shared03.fact837 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1578 : BaireSpace (sp50) :=
  propLogic47 _ _ _ Shared03.fact103 Shared03.fact824 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1579 : T0Space (sp50) :=
  propLogic47 _ _ _ Shared03.fact120 Shared03.fact839 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1580 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic46 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : ¬(T1Space (sp53)) :=
  propLogic46 _ _ _ Shared03.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic46 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : ¬(T2Space (sp53)) :=
  propLogic46 _ _ _ Shared03.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : TopologyByExample.DSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact115 Shared03.fact347 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact121 Shared03.fact349 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : TopologyByExample.SoberSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact111 Shared03.fact348 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic48 _ _ _ Shared03.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic48 _ _ _ Shared03.fact119 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic48 _ _ _ Shared03.fact101 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic48 _ _ _ Shared03.fact100 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic48 _ _ _ Shared03.fact112 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1592 : ¬(CompactSpace (sp53)) :=
  propLogic48 _ _ _ Shared03.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1593 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic48 _ _ _ Shared03.fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1594 : ¬(PrespectralSpace (sp53)) :=
  propLogic48 _ _ _ Shared03.fact110 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1595 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact107 Shared03.fact787 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1596 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic48 _ _ _ Shared03.fact117 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1597 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic46 _ _ _ Shared03.fact849 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1598 : ¬(Finite (sp53)) :=
  propLogic48 _ _ _ Shared03.fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1599 : Countable (sp53) :=
  propLogic47 _ _ _ Shared03.fact113 Shared03.fact363 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1600 : FirstCountableTopology (sp53) :=
  propLogic47 _ _ _ fact1266 Shared03.fact365 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1601 : SecondCountableTopology (sp53) :=
  propLogic47 _ _ _ fact1268 Shared03.fact364 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1602 : BaireSpace (sp53) :=
  propLogic47 _ _ _ Shared03.fact103 Shared03.fact823 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1603 : T0Space (sp53) :=
  propLogic47 _ _ _ Shared03.fact120 Shared03.fact372 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1604 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic43 _ _ fact1532 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1605 : Nonempty (sp16) := by
  have h3483 : Nonempty TopologyByExample.MetricFan := condition1247
  let : Nonempty TopologyByExample.MetricFan := h3483
  have h3482 : Nonempty (sp16) := inferInstance
  exact h3482
private theorem fact1606 : ¬(T1Space (sp7)) :=
  have _h3484 : Nonempty (sp16) := condition1605
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact1607 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h3487 : Nonempty (sp16) := condition1605
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact1608 : ¬(T2Space (sp7)) :=
  have _h3490 : Nonempty (sp16) := condition1605
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact1609 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic43 _ _ fact1536 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact1610 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic43 _ _ fact1537 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact1611 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic43 _ _ fact1538 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact1612 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic43 _ _ fact1539 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact1613 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic43 _ _ fact1540 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact1614 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic43 _ _ fact1541 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact1615 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic43 _ _ fact1542 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact1616 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic43 _ _ fact1543 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact1617 : CompactSpace (sp7) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact1618 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic43 _ _ fact1545 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact1619 : ¬(PrespectralSpace (sp7)) :=
  propLogic43 _ _ fact1546 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact1620 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic44 _ _ fact1547 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact1621 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ fact1548 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact1622 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h3519 : Nonempty (sp16) := condition1605
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1623 : ¬(Finite (sp7)) :=
  propLogic43 _ _ fact1550 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact1624 : Countable (sp7) :=
  propLogic44 _ _ fact1551 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact1625 : FirstCountableTopology (sp7) :=
  propLogic44 _ _ fact1552 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact1626 : SecondCountableTopology (sp7) :=
  propLogic44 _ _ fact1553 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact1627 : BaireSpace (sp7) :=
  propLogic44 _ _ fact1554 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact1628 : T0Space (sp7) :=
  propLogic44 _ _ fact1555 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact1629 : TopologyByExample.TDSpace (sp20) :=
  propLogic44 _ _ fact1556 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1630 : Nonempty (sp50) := by
  have h3537 : Nonempty TopologyByExample.MetricFan := condition1247
  let : Nonempty TopologyByExample.MetricFan := h3537
  have h3536 : Nonempty (sp50) := inferInstance
  exact h3536
private theorem fact1631 : ¬(T1Space (sp20)) :=
  have _h3538 : Nonempty (sp50) := condition1630
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact1632 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3541 : Nonempty (sp50) := condition1630
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact1633 : ¬(T2Space (sp20)) :=
  have _h3544 : Nonempty (sp50) := condition1630
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact1634 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic43 _ _ fact1560 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact1635 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic43 _ _ fact1561 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact1636 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic43 _ _ fact1562 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact1637 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic43 _ _ fact1563 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact1638 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic43 _ _ fact1564 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact1639 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic43 _ _ fact1565 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact1640 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic43 _ _ fact1566 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact1641 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic43 _ _ fact1567 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact1642 : CompactSpace (sp20) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact1643 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic43 _ _ fact1569 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact1644 : ¬(PrespectralSpace (sp20)) :=
  propLogic43 _ _ fact1570 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact1645 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic44 _ _ fact1571 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact1646 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic43 _ _ fact1572 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact1647 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3573 : Nonempty (sp50) := condition1630
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1648 : ¬(Finite (sp20)) :=
  propLogic43 _ _ fact1574 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact1649 : Countable (sp20) :=
  propLogic44 _ _ fact1575 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact1650 : FirstCountableTopology (sp20) :=
  propLogic44 _ _ fact1576 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact1651 : SecondCountableTopology (sp20) :=
  propLogic44 _ _ fact1577 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact1652 : BaireSpace (sp20) :=
  propLogic44 _ _ fact1578 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact1653 : T0Space (sp20) :=
  propLogic44 _ _ fact1579 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact1654 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic43 _ _ fact1580 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1655 : Nonempty (sp53) := by
  have h3591 : Nonempty TopologyByExample.MetricFan := condition1247
  let : Nonempty TopologyByExample.MetricFan := h3591
  have h3590 : Nonempty (sp53) := inferInstance
  exact h3590
private theorem fact1656 : ¬(T1Space (sp22)) :=
  have _h3592 : Nonempty (sp53) := condition1655
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1657 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3595 : Nonempty (sp53) := condition1655
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1658 : ¬(T2Space (sp22)) :=
  have _h3598 : Nonempty (sp53) := condition1655
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1659 : TopologyByExample.DSpace (sp22) :=
  propLogic44 _ _ fact1584 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1660 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic44 _ _ fact1585 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1661 : TopologyByExample.SoberSpace (sp22) :=
  propLogic44 _ _ fact1586 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1662 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic43 _ _ fact1587 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1663 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic43 _ _ fact1588 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1664 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic43 _ _ fact1589 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1665 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic43 _ _ fact1590 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1666 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic43 _ _ fact1591 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1667 : CompactSpace (sp22) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1668 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic43 _ _ fact1593 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1669 : ¬(PrespectralSpace (sp22)) :=
  propLogic43 _ _ fact1594 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1670 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic44 _ _ fact1595 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1671 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic43 _ _ fact1596 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1672 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3627 : Nonempty (sp53) := condition1655
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1673 : ¬(Finite (sp22)) :=
  propLogic43 _ _ fact1598 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1674 : Countable (sp22) :=
  propLogic44 _ _ fact1599 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1675 : FirstCountableTopology (sp22) :=
  propLogic44 _ _ fact1600 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1676 : SecondCountableTopology (sp22) :=
  propLogic44 _ _ fact1601 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1677 : BaireSpace (sp22) :=
  propLogic44 _ _ fact1602 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1678 : T0Space (sp22) :=
  propLogic44 _ _ fact1603 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1679 : TopologyByExample.TDSpace (sp61) :=
  propLogic44 _ _ Shared03.fact118 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MetricFan)))
private theorem fact1680 : ¬(T1Space (sp61)) :=
  have _h3644 : Nonempty TopologyByExample.MetricFan := condition1247
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact1681 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h3647 : Nonempty TopologyByExample.MetricFan := condition1247
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1682 : ¬(T2Space (sp61)) :=
  have _h3650 : Nonempty TopologyByExample.MetricFan := condition1247
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact1683 : TopologyByExample.DSpace (sp61) :=
  propLogic44 _ _ Shared03.fact115 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1684 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic44 _ _ Shared03.fact121 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MetricFan)))
private theorem fact1685 : TopologyByExample.SoberSpace (sp61) :=
  propLogic44 _ _ Shared03.fact111 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MetricFan)))
private theorem fact1686 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic43 _ _ Shared03.fact98 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MetricFan)))
private theorem fact1687 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic43 _ _ Shared03.fact119 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MetricFan)))
private theorem fact1688 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact101 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1689 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact100 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1690 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact112 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1691 : CompactSpace (sp61) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1692 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact97 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1693 : ¬(PrespectralSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact110 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MetricFan)))
private theorem fact1694 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic44 _ _ Shared03.fact107 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MetricFan)))
private theorem fact1695 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic43 _ _ Shared03.fact117 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MetricFan)))
private theorem fact1696 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h3679 : Nonempty TopologyByExample.MetricFan := condition1247
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1697 : ¬(Finite (sp61)) :=
  propLogic43 _ _ Shared03.fact116 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MetricFan)))
private theorem fact1698 : Countable (sp61) :=
  propLogic44 _ _ Shared03.fact113 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1699 : FirstCountableTopology (sp61) :=
  propLogic44 _ _ fact1266 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1700 : SecondCountableTopology (sp61) :=
  propLogic44 _ _ fact1268 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1701 : BaireSpace (sp61) :=
  propLogic44 _ _ Shared03.fact103 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact1702 : T0Space (sp61) :=
  propLogic44 _ _ Shared03.fact120 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact1703 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic28 _ _ _ Shared03.fact102 Shared03.fact104 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
-- 10001000000000000000000: sum(misra-e0, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (17 : Nat).testBit i.val) :=
  Core.mk_realises 17 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact23, realises3⟩
-- 11001000000000000000000: sum(misra-e0, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (19 : Nat).testBit i.val) :=
  Core.mk_realises 19 (dec_true fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (19 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact47, realises4⟩
-- 00000000000010000000000: open-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact48, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4096 : Nat).testBit i.val) :=
  Core.mk_realises 4096 (dec_false fact48) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact73, realises14⟩
-- 00000000000000010000000: sum(misra-e0, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (32768 : Nat).testBit i.val) :=
  Core.mk_realises 32768 (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact97, realises59⟩
-- 10000000000000010000000: sum(misra-e0, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (32769 : Nat).testBit i.val) :=
  Core.mk_realises 32769 (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact121, realises60⟩
-- 10001000000000010000000: sum(misra-e0, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (32785 : Nat).testBit i.val) :=
  Core.mk_realises 32785 (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32785 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact145, realises62⟩
-- 11001000000000010000000: sum(misra-e0, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) := ⟨fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (32787 : Nat).testBit i.val) :=
  Core.mk_realises 32787 (dec_true fact146) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32787 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)), inferInstance, fact169, realises63⟩
-- 00000000000010010000000: open-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact170, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (36864 : Nat).testBit i.val) :=
  Core.mk_realises 36864 (dec_false fact170) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact194, realises76⟩
-- 10001000000010010000000: open-extension(sum(misra-e0, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) := ⟨fact195, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (36881 : Nat).testBit i.val) :=
  Core.mk_realises 36881 (dec_true fact195) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36881 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))), inferInstance, fact219, realises79⟩
-- 00000000000101000000100: sum(long-ray, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  Core.mk_realises 1058816 (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact243, realises227⟩
-- 10000000000101000000100: sum(long-ray, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  Core.mk_realises 1058817 (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact267, realises228⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact268, fact269, fact270, fact271, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact292, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact316, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact317, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact317) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact342, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact366, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_false fact379) (dec_true fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact390, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact414, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact415) (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_true fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact438, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact439, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact439) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_true fact452) (dec_true fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact463, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact464, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact464) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_true fact477) (dec_true fact478) (dec_false fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact488, realises290⟩
-- 00000000000000000000001: closed-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness499 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises499 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow499 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact512, realises499⟩
-- 10000000000000000000001: sum(misra-e0, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness500 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises500 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  Core.mk_realises 4194305 (dec_true fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow500 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact536, realises500⟩
-- 10001000000000000000001: sum(misra-e0, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness502 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises502 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  Core.mk_realises 4194321 (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_true fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow502 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact560, realises502⟩
-- 11001000000000000000001: sum(misra-e0, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness503 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises503 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  Core.mk_realises 4194323 (dec_true fact561) (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow503 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact584, realises503⟩
-- 10001110000000000000001: product(misra-e0, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness508 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact585, fact587, fact588, fact589, fact590, fact592, fact591, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises508 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  Core.mk_realises 4194417 (dec_true fact585) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_true fact590) (dec_true fact592) (dec_true fact591) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow508 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact609, realises508⟩
-- 11001110000000000000001: product(misra-e0, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness509 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact610, fact611, fact613, fact614, fact615, fact617, fact616, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises509 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  Core.mk_realises 4194419 (dec_true fact610) (dec_true fact611) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_true fact617) (dec_true fact616) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_true fact633)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow509 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact634, realises509⟩
-- 00000000000010000000001: closed-extension(open-extension(sum(misra-e0, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness513 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact635, fact637, fact639, fact643, fact636, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact638, fact654, fact661, fact662, fact663, fact659, fact664, fact665⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises513 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  Core.mk_realises 4198400 (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_false fact643) (dec_false fact636) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_false fact638) (dec_false fact654) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact659) (dec_false fact664) (dec_true fact665)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow513 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact666, realises513⟩
-- 10001110000010000000001: open-extension(product(misra-e0, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness521 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact667, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises521 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  Core.mk_realises 4198513 (dec_true fact667) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_true fact673) (dec_true fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow521 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact691, realises521⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact692, fact694, fact695, fact696, fact697, fact699, fact698, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact692) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_true fact697) (dec_true fact699) (dec_true fact698) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_true fact705) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact716, realises545⟩
-- 00000000000000010000001: closed-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness578 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises578 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  Core.mk_realises 4227072 (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow578 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact740, realises578⟩
-- 10000000000000010000001: sum(misra-e0, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness579 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises579 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  Core.mk_realises 4227073 (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow579 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact764, realises579⟩
-- 10001000000000010000001: sum(misra-e0, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness581 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises581 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  Core.mk_realises 4227089 (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow581 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact788, realises581⟩
-- 11001000000000010000001: sum(misra-e0, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness582 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) := ⟨fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises582 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  Core.mk_realises 4227091 (dec_true fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow582 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)), inferInstance, fact812, realises582⟩
-- 10001110000000010000001: closed-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness588 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) := ⟨fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises588 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  Core.mk_realises 4227185 (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817) (dec_true fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow588 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)), inferInstance, fact836, realises588⟩
-- 11111110000000010000001: misra-e0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness591 : (TopologyByExample.TDSpace TopologyByExample.MisraE0) ∧ (T1Space TopologyByExample.MisraE0) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraE0) ∧ (T2Space TopologyByExample.MisraE0) ∧ (TopologyByExample.DSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraE0) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0)) ∧ (¬(CompactSpace TopologyByExample.MisraE0)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraE0)) ∧ (¬(PrespectralSpace TopologyByExample.MisraE0)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraE0) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraE0)) ∧ (¬(Finite TopologyByExample.MisraE0)) ∧ (¬(Countable TopologyByExample.MisraE0)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraE0)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraE0)) ∧ (BaireSpace TopologyByExample.MisraE0) := ⟨Shared02.fact257, Shared02.fact243, Shared02.fact248, Shared02.fact242, Shared02.fact270, Shared02.fact278, Shared02.fact262, Shared02.fact247, Shared02.fact276, Shared02.fact255, Shared02.fact258, Shared02.fact266, Shared02.fact261, Shared02.fact265, Shared02.fact254, Shared02.fact259, Shared02.fact275, Shared02.fact253, Shared02.fact272, Shared02.fact269, Shared02.fact274, Shared02.fact277, Shared02.fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises591 : Core.studyRow (TopologyByExample.MisraE0) = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  Core.mk_realises 4227199 (dec_true Shared02.fact257) (dec_true Shared02.fact243) (dec_true Shared02.fact248) (dec_true Shared02.fact242) (dec_true Shared02.fact270) (dec_true Shared02.fact278) (dec_true Shared02.fact262) (dec_false Shared02.fact247) (dec_false Shared02.fact276) (dec_false Shared02.fact255) (dec_false Shared02.fact258) (dec_false Shared02.fact266) (dec_false Shared02.fact261) (dec_false Shared02.fact265) (dec_false Shared02.fact254) (dec_true Shared02.fact259) (dec_false Shared02.fact275) (dec_false Shared02.fact253) (dec_false Shared02.fact272) (dec_false Shared02.fact269) (dec_false Shared02.fact274) (dec_false Shared02.fact277) (dec_true Shared02.fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow591 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraE0), inferInstance, Shared02.fact250, realises591⟩
-- 00000000000010010000001: closed-extension(open-extension(sum(misra-e0, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness595 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact837, fact839, fact841, fact845, fact838, fact840, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact863, fact864, fact865, fact861, fact866, fact867⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises595 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  Core.mk_realises 4231168 (dec_false fact837) (dec_false fact839) (dec_false fact841) (dec_false fact845) (dec_false fact838) (dec_false fact840) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_false fact856) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact861) (dec_false fact866) (dec_true fact867)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow595 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact868, realises595⟩
-- 10001000000010010000001: open-extension(sum(misra-e0, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness598 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) := ⟨fact869, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises598 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  Core.mk_realises 4231185 (dec_true fact869) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow598 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))), inferInstance, fact893, realises598⟩
-- 10001110000010010000001: open-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness603 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) := ⟨fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises603 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  Core.mk_realises 4231281 (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_true fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow603 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraE0)), inferInstance, fact917, realises603⟩
-- 11001110000000010001001: sum(metric-fan, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness711 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises711 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  Core.mk_realises 4751475 (dec_true fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_true fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow711 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact941, realises711⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_false fact954) (dec_true fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_true fact964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact965, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact966, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact966) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_false fact988) (dec_true fact989)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact990, realises759⟩
-- 00001110000101000000101: sum(long-ray, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness760 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact991, fact992, fact993, fact994, fact995, fact997, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1018⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises760 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  Core.mk_realises 5253232 (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_true fact997) (dec_true fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_true fact1018)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow760 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1019, realises760⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1020, fact1021, fact1022, fact1023, fact1024, fact1026, fact1025, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024) (dec_true fact1026) (dec_true fact1025) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_false fact1041) (dec_true fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1043, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1044, fact1046, fact1048, fact1052, fact1045, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1047, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1044) (dec_false fact1046) (dec_false fact1048) (dec_false fact1052) (dec_false fact1045) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_true fact1060) (dec_true fact1061) (dec_false fact1062) (dec_false fact1047) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_false fact1068) (dec_true fact1069)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1070, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_true fact1084) (dec_false fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091) (dec_false fact1092) (dec_true fact1093)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1094, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1095, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1095) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_true fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_true fact1118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1119, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_true fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_true fact1142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1143, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_true fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_true fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_true fact1164) (dec_false fact1165) (dec_true fact1166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1167, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_true fact1173) (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_false fact1189) (dec_true fact1190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1191, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact80, Shared03.fact68, Shared03.fact73, Shared03.fact67, fact272, fact996, fact998, Shared03.fact72, Shared03.fact94, Shared03.fact79, Shared03.fact81, Shared03.fact87, Shared03.fact83, Shared03.fact86, Shared03.fact78, Shared03.fact82, Shared03.fact93, Shared03.fact77, Shared03.fact91, Shared03.fact90, Shared03.fact92, Shared03.fact95, fact1017⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact80) (dec_true Shared03.fact68) (dec_true Shared03.fact73) (dec_true Shared03.fact67) (dec_true fact272) (dec_true fact996) (dec_true fact998) (dec_false Shared03.fact72) (dec_false Shared03.fact94) (dec_false Shared03.fact79) (dec_false Shared03.fact81) (dec_true Shared03.fact87) (dec_false Shared03.fact83) (dec_true Shared03.fact86) (dec_false Shared03.fact78) (dec_true Shared03.fact82) (dec_false Shared03.fact93) (dec_false Shared03.fact77) (dec_false Shared03.fact91) (dec_false Shared03.fact90) (dec_true Shared03.fact92) (dec_false Shared03.fact95) (dec_true fact1017)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact96, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_true fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_true fact1204) (dec_true fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212) (dec_false fact1213) (dec_true fact1214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1215, realises842⟩
-- 11111110000000010100101: michael-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness884 : (TopologyByExample.TDSpace TopologyByExample.MichaelLine) ∧ (T1Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.KCSpace TopologyByExample.MichaelLine) ∧ (T2Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.DSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.MichaelLine) ∧ (¬(AlexandrovDiscrete TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(CompactSpace TopologyByExample.MichaelLine)) ∧ (¬(LocallyCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(PrespectralSpace TopologyByExample.MichaelLine)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MichaelLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine)) ∧ (ZeroDimensionalSpace TopologyByExample.MichaelLine) ∧ (¬(Finite TopologyByExample.MichaelLine)) ∧ (¬(Countable TopologyByExample.MichaelLine)) ∧ (FirstCountableTopology TopologyByExample.MichaelLine) ∧ (¬(SecondCountableTopology TopologyByExample.MichaelLine)) ∧ (BaireSpace TopologyByExample.MichaelLine) := ⟨fact1219, fact1218, fact1220, fact1217, fact1221, fact1222, fact1223, fact1226, fact1227, fact1229, fact1228, fact1230, fact1231, fact1225, fact1232, fact1233, fact1234, fact1235, fact1237, fact1240, fact1241, fact1242, fact1243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises884 : Core.studyRow (TopologyByExample.MichaelLine) = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  Core.mk_realises 5406847 (dec_true fact1219) (dec_true fact1218) (dec_true fact1220) (dec_true fact1217) (dec_true fact1221) (dec_true fact1222) (dec_true fact1223) (dec_false fact1226) (dec_false fact1227) (dec_false fact1229) (dec_false fact1228) (dec_false fact1230) (dec_false fact1231) (dec_false fact1225) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1237) (dec_false fact1240) (dec_true fact1241) (dec_false fact1242) (dec_true fact1243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow884 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MichaelLine), inferInstance, fact1244, realises884⟩
-- 11001110000000000000111: product(metric-fan, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness894 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1245, fact1246, fact1248, fact1249, fact1250, fact1252, fact1251, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1267, fact1269, fact1270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises894 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  Core.mk_realises 7340147 (dec_true fact1245) (dec_true fact1246) (dec_false fact1248) (dec_false fact1249) (dec_true fact1250) (dec_true fact1252) (dec_true fact1251) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1267) (dec_true fact1269) (dec_true fact1270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow894 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1271, realises894⟩
-- 10001110000010000000111: open-extension(product(metric-fan, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness901 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1272, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises901 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  Core.mk_realises 7344241 (dec_true fact1272) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_true fact1294) (dec_true fact1295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow901 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1296, realises901⟩
-- 00000000000000000001111: sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1015 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1015 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  Core.mk_realises 7864320 (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1015 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1320, realises1015⟩
-- 10000000000000000001111: sum(metric-fan, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1016 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1016 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  Core.mk_realises 7864321 (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1016 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1344, realises1016⟩
-- 00001110000000000001111: sum(metric-fan, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1019 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1019 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  Core.mk_realises 7864432 (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_true fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366) (dec_true fact1367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1019 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1368, realises1019⟩
-- 10001110000000000001111: product(metric-fan, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1020 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1369, fact1370, fact1371, fact1372, fact1373, fact1375, fact1374, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1020 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  Core.mk_realises 7864433 (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1375) (dec_true fact1374) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_true fact1389) (dec_true fact1390) (dec_true fact1391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1020 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1392, realises1020⟩
-- 11001110000000000001111: sum(metric-fan, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1021 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1021 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  Core.mk_realises 7864435 (dec_true fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1021 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1416, realises1021⟩
-- 00000000000010000001111: open-extension(sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1022 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1417, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1022 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  Core.mk_realises 7868416 (dec_false fact1417) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1022 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1441, realises1022⟩
-- 10000000000010000001111: sum(nat-two-tops-alexandrov, open-extension(product(metric-fan, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1023 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1451, fact1453, fact1455, fact1457, fact1459, fact1461, fact1463, fact1465, fact1467, fact1469, fact1470, fact1471, fact1473, fact1475, fact1477, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1023 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  Core.mk_realises 7868417 (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1451) (dec_false fact1453) (dec_false fact1455) (dec_false fact1457) (dec_false fact1459) (dec_true fact1461) (dec_false fact1463) (dec_false fact1465) (dec_false fact1467) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1473) (dec_true fact1475) (dec_true fact1477) (dec_true fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1023 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1481, realises1023⟩
-- 00001110000010000001111: open-extension(sum(metric-fan, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1026 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1482, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1026 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  Core.mk_realises 7868528 (dec_false fact1482) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_true fact1503) (dec_true fact1504) (dec_true fact1505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1026 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1506, realises1026⟩
-- 10001110000010000001111: open-extension(sum(metric-fan, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1027 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1507, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1027 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  Core.mk_realises 7868529 (dec_true fact1507) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_true fact1513) (dec_true fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527) (dec_true fact1528) (dec_true fact1529) (dec_true fact1530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1027 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1531, realises1027⟩
-- 00000000000000010001111: sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1058 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1058 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  Core.mk_realises 7897088 (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553) (dec_true fact1554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1058 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1555, realises1058⟩
-- 10000000000000010001111: sum(metric-fan, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1059 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1059 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  Core.mk_realises 7897089 (dec_true fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1059 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1579, realises1059⟩
-- 00001110000000010001111: sum(metric-fan, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1062 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1062 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  Core.mk_realises 7897200 (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601) (dec_true fact1602)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1062 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1603, realises1062⟩
-- 00000000000010010001111: open-extension(sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1065 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1604, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1065 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  Core.mk_realises 7901184 (dec_false fact1604) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_true fact1624) (dec_true fact1625) (dec_true fact1626) (dec_true fact1627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1065 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1628, realises1065⟩
-- 10000000000010010001111: open-extension(sum(metric-fan, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1066 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1629, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1066 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  Core.mk_realises 7901185 (dec_true fact1629) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_true fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1066 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1653, realises1066⟩
-- 00001110000010010001111: open-extension(sum(metric-fan, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1069 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1654, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1069 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  Core.mk_realises 7901296 (dec_false fact1654) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_false fact1668) (dec_false fact1669) (dec_true fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1069 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1678, realises1069⟩
-- 10001110000010010001111: open-extension(metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1070 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) := ⟨fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1070 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)) = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  Core.mk_realises 7901297 (dec_true fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1070 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MetricFan)), inferInstance, fact1702, realises1070⟩
-- 11111110000000010101111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1111 : (TopologyByExample.TDSpace TopologyByExample.MetricFan) ∧ (T1Space TopologyByExample.MetricFan) ∧ (TopologyByExample.KCSpace TopologyByExample.MetricFan) ∧ (T2Space TopologyByExample.MetricFan) ∧ (TopologyByExample.DSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.SoberSpace TopologyByExample.MetricFan) ∧ (¬(AlexandrovDiscrete TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (¬(PrespectralSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MetricFan) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan)) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (¬(Finite TopologyByExample.MetricFan)) ∧ (Countable TopologyByExample.MetricFan) ∧ (FirstCountableTopology TopologyByExample.MetricFan) ∧ (SecondCountableTopology TopologyByExample.MetricFan) ∧ (BaireSpace TopologyByExample.MetricFan) := ⟨Shared03.fact118, Shared03.fact114, Shared03.fact106, Shared03.fact105, Shared03.fact115, Shared03.fact121, Shared03.fact111, Shared03.fact98, Shared03.fact119, Shared03.fact101, Shared03.fact100, Shared03.fact112, Shared03.fact109, Shared03.fact97, Shared03.fact110, Shared03.fact107, Shared03.fact117, fact1703, Shared03.fact116, Shared03.fact113, fact1266, fact1268, Shared03.fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1111 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  Core.mk_realises 8028287 (dec_true Shared03.fact118) (dec_true Shared03.fact114) (dec_true Shared03.fact106) (dec_true Shared03.fact105) (dec_true Shared03.fact115) (dec_true Shared03.fact121) (dec_true Shared03.fact111) (dec_false Shared03.fact98) (dec_false Shared03.fact119) (dec_false Shared03.fact101) (dec_false Shared03.fact100) (dec_false Shared03.fact112) (dec_false Shared03.fact109) (dec_false Shared03.fact97) (dec_false Shared03.fact110) (dec_true Shared03.fact107) (dec_false Shared03.fact117) (dec_true fact1703) (dec_false Shared03.fact116) (dec_true Shared03.fact113) (dec_true fact1266) (dec_true fact1268) (dec_true Shared03.fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, Shared03.fact120, realises1111⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
