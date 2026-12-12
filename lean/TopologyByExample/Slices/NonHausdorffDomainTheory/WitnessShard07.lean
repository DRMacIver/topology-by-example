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
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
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
import TopologyByExample.Theorems.CompactHausdorffProperties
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
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp2 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := (TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp14 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp16 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp18 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp20 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp28 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp29 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp30 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp34 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp36 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp38 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp39 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp40 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp41 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp44 := (TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp45 := (TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)
private noncomputable abbrev sp47 := (TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp48 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp49 := (TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp50 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp51 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp52 := (TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp53 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp54 := (TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp55 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp56 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp58 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp60 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp61 := TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.MetricFan)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp64 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic22 _ _ _ Shared02.fact751 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1 : ¬(T1Space (sp20)) :=
  propLogic22 _ _ _ Shared02.fact754 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic22 _ _ _ Shared02.fact744 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact3 : ¬(T2Space (sp20)) :=
  propLogic22 _ _ _ Shared02.fact755 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic22 _ _ _ Shared02.fact740 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic22 _ _ _ Shared02.fact756 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic22 _ _ _ Shared02.fact749 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact7 : T2Space TopologyByExample.MisraE0 := inferInstance
private theorem fact8 : T1Space TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact9 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
private theorem fact10 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic18 _ _ fact9 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact11 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
private theorem fact12 : ¬(AlexandrovDiscrete TopologyByExample.MisraE0) :=
  propLogic3 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact13 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact14 : TopologyByExample.TDSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact15 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0) :=
  propLogic7 _ _ _ fact14 fact12 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact16 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic25 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact17 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
private theorem fact18 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact19 : T0Space TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact20 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
private theorem fact21 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) :=
  propLogic32 _ _ _ fact19 fact21 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraE0)))
private theorem fact23 : ¬(PrespectralSpace TopologyByExample.MisraE0) :=
  propLogic5 _ _ _ fact17 fact22 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact24 : ¬(TopologyByExample.BSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact25 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic25 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.CSpace TopologyByExample.MisraE0) :=
  propLogic7 _ _ _ fact14 fact12 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact27 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.SoberSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact29 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic5 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact30 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic28 _ _ _ fact7 fact29 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
private theorem fact31 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact32 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0) :=
  propLogic36 _ _ _ fact28 fact31 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact33 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact35 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact36 : ¬(CompactSpace (sp20)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp20)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic22 _ _ _ Shared02.fact734 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0) :=
  propLogic18 _ _ fact35 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic25 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraE0.not_countableChainCondition
private theorem fact44 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraE0) :=
  propLogic18 _ _ fact43 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraE0)))
private theorem fact45 : ¬(Finite TopologyByExample.MisraE0) :=
  propLogic92 _ _ _ fact7 fact44 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraE0)))
private theorem fact46 : ¬(Finite (sp20)) :=
  propLogic25 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraE0) :=
  propLogic18 _ _ fact43 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraE0)))
private theorem fact48 : ¬(Countable TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraE0)))
private theorem fact49 : ¬(Countable (sp20)) :=
  propLogic25 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact50 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact51 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic93 _ _ _ _ fact50 fact8 fact11 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact52 : ¬(FirstCountableTopology (sp20)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact53 : ¬(SecondCountableTopology TopologyByExample.MisraE0) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraE0)))
private theorem fact54 : ¬(SecondCountableTopology (sp20)) :=
  propLogic25 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact55 : ¬(BaireSpace (sp20)) :=
  propLogic22 _ _ _ Shared02.fact733 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact56 : T0Space (sp20) :=
  propLogic23 _ _ _ fact19 Shared02.fact752 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact57 : TopologyByExample.TDSpace (sp34) :=
  propLogic23 _ _ _ fact14 Shared02.fact795 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(T1Space (sp34)) :=
  propLogic22 _ _ _ Shared02.fact798 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic22 _ _ _ Shared02.fact788 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : ¬(T2Space (sp34)) :=
  propLogic22 _ _ _ Shared02.fact800 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic22 _ _ _ Shared02.fact781 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic22 _ _ _ Shared02.fact801 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic22 _ _ _ Shared02.fact794 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic25 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic25 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(CompactSpace (sp34)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : ¬(PrespectralSpace (sp34)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic22 _ _ _ Shared02.fact769 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact74 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic25 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact75 : ¬(Finite (sp34)) :=
  propLogic25 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact76 : ¬(Countable (sp34)) :=
  propLogic25 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact77 : ¬(FirstCountableTopology (sp34)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact78 : ¬(SecondCountableTopology (sp34)) :=
  propLogic25 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact79 : ¬(BaireSpace (sp34)) :=
  propLogic22 _ _ _ Shared02.fact763 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact80 : T0Space (sp34) :=
  propLogic23 _ _ _ fact19 Shared02.fact797 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact81 : TopologyByExample.TDSpace (sp28) :=
  propLogic69 _ _ _ fact14 Shared02.fact554 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact82 : ¬(T1Space (sp28)) :=
  propLogic71 _ _ _ Shared02.fact557 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact83 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic71 _ _ _ Shared02.fact544 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact84 : ¬(T2Space (sp28)) :=
  propLogic71 _ _ _ Shared02.fact559 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact85 : TopologyByExample.DSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact86 : TopologyByExample.DSpace (sp28) :=
  propLogic69 _ _ _ fact85 Shared02.fact536 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic71 _ _ _ Shared02.fact560 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact88 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic71 _ _ _ Shared02.fact552 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact89 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic70 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact90 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic70 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic70 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic70 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact93 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic70 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact94 : ¬(CompactSpace (sp28)) :=
  propLogic70 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact95 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic70 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact96 : ¬(PrespectralSpace (sp28)) :=
  propLogic70 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact97 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic71 _ _ _ Shared02.fact530 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact98 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic70 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic70 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact100 : ¬(Finite (sp28)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact101 : ¬(Countable (sp28)) :=
  propLogic70 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact102 : ¬(FirstCountableTopology (sp28)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact103 : ¬(SecondCountableTopology (sp28)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact104 : ¬(BaireSpace (sp28)) :=
  propLogic71 _ _ _ Shared02.fact528 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact105 : T0Space (sp28) :=
  propLogic69 _ _ _ fact19 Shared02.fact555 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact106 : TopologyByExample.TDSpace (sp36) :=
  propLogic69 _ _ _ fact14 Shared02.fact511 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact107 : T1Space (sp36) :=
  propLogic69 _ _ _ fact8 Shared02.fact515 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact499 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact109 : ¬(T2Space (sp36)) :=
  propLogic71 _ _ _ Shared02.fact517 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact110 : TopologyByExample.DSpace (sp36) :=
  propLogic69 _ _ _ fact85 Shared02.fact490 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact111 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact518 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact112 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact508 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact113 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic70 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic70 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact115 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic70 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact116 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic70 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic70 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact118 : ¬(CompactSpace (sp36)) :=
  propLogic70 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact119 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic70 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact120 : ¬(PrespectralSpace (sp36)) :=
  propLogic70 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact473 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic70 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic70 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact124 : ¬(Finite (sp36)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact125 : ¬(Countable (sp36)) :=
  propLogic70 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact126 : ¬(FirstCountableTopology (sp36)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact127 : ¬(SecondCountableTopology (sp36)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact128 : ¬(BaireSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact470 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact129 : T0Space (sp36) :=
  propLogic69 _ _ _ fact19 Shared02.fact514 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact130 : TopologyByExample.TDSpace (sp38) :=
  propLogic6 _ _ _ Shared03.fact233 Shared03.fact539 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h252 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition132 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h254 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h254
private theorem fact133 : ¬(T1Space (sp38)) :=
  have _h253 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h255 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic29 _ _ _ Shared02.fact556 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact134 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h258 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h259 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic83 _ _ _ Shared00.fact333 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact135 : ¬(T2Space (sp38)) :=
  have _h262 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h263 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic29 _ _ _ Shared00.fact340 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact136 : TopologyByExample.DSpace (sp38) :=
  propLogic6 _ _ _ Shared03.fact254 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact137 : TopologyByExample.SoberSpace (sp38) :=
  propLogic6 _ _ _ Shared03.fact249 Shared03.fact513 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact138 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp38)))
private theorem fact139 : ¬(AlexandrovDiscrete (sp38)) :=
  have _h272 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h273 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact230 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  have _h276 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h277 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic53 _ _ _ _ _ Shared03.fact259 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact141 : ¬(TopologyByExample.BSpace (sp38)) :=
  have _h280 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h281 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact235 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact142 : ¬(TopologyByExample.CSpace (sp38)) :=
  have _h284 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h285 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact234 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact143 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  have _h288 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h289 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact250 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact144 : ¬(CompactSpace (sp38)) :=
  have _h292 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h293 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact243 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact145 : ¬(LocallyCompactSpace (sp38)) :=
  have _h296 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h297 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic56 _ _ _ Shared03.fact247 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact146 : ¬(PrespectralSpace (sp38)) :=
  have _h300 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h301 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact248 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact147 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  have _h304 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h305 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ _ _ Shared03.fact519 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact148 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  have _h308 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h309 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact258 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact149 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h312 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h313 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact265 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact150 : ¬(Finite (sp38)) :=
  have _h316 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h317 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact256 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact151 : ¬(Countable (sp38)) :=
  have _h320 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h321 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared03.fact253 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact152 : ¬(FirstCountableTopology (sp38)) :=
  have _h324 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic26 _ _ Shared03.fact257 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact153 : ¬(SecondCountableTopology (sp38)) :=
  have _h327 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic26 _ _ Shared03.fact260 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact154 : ¬(BaireSpace (sp38)) :=
  have _h330 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h331 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic50 _ _ _ _ _ _ _ Shared03.fact238 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact155 : T0Space (sp38) :=
  propLogic6 _ _ _ Shared03.fact261 Shared03.fact538 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact156 : TopologyByExample.TDSpace (sp39) :=
  propLogic34 _ _ _ Shared03.fact233 Shared03.fact495 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact157 : T1Space (sp39) :=
  propLogic34 _ _ _ Shared03.fact232 Shared03.fact486 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition158 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h341 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h341
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h340 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h342 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic65 _ _ _ Shared02.fact498 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact160 : ¬(T2Space (sp39)) :=
  have _h345 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h346 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact516 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact161 : TopologyByExample.DSpace (sp39) :=
  propLogic34 _ _ _ Shared03.fact254 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact162 : TopologyByExample.SoberSpace (sp39) :=
  propLogic34 _ _ _ Shared03.fact249 Shared02.fact622 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact163 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp39)))
private theorem fact164 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h355 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h356 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact458 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact165 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h359 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h360 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic88 _ _ _ _ _ Shared02.fact503 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact166 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h363 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h364 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact463 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact167 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h367 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h368 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact462 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact168 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  have _h371 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h372 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic25 _ _ _ Shared03.fact250 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : ¬(CompactSpace (sp39)) :=
  have _h375 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h376 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic25 _ _ _ Shared03.fact243 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact170 : ¬(LocallyCompactSpace (sp39)) :=
  have _h379 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h380 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic99 _ _ _ Shared03.fact247 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact171 : ¬(PrespectralSpace (sp39)) :=
  have _h383 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h384 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic25 _ _ _ Shared03.fact248 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact172 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h387 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h388 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic64 _ _ _ _ _ Shared03.fact478 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact173 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h391 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h392 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact501 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact174 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h395 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h396 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact456 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact175 : ¬(Finite (sp39)) :=
  have _h399 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact491 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact176 : ¬(Countable (sp39)) :=
  have _h403 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h404 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact486 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact177 : ¬(FirstCountableTopology (sp39)) :=
  have _h407 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ Shared03.fact257 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact178 : ¬(SecondCountableTopology (sp39)) :=
  have _h410 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ Shared03.fact260 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact179 : ¬(BaireSpace (sp39)) :=
  have _h413 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h414 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic86 _ _ _ _ _ _ _ Shared03.fact238 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact180 : T0Space (sp39) :=
  propLogic34 _ _ _ Shared03.fact261 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact181 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic13 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty TopologyByExample.MisraE0 := by
  have h422 : Nonempty TopologyByExample.MisraE0 := inferInstance
  exact h422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition183 : Nonempty (sp20) := by
  have h423 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h423
  have h421 : Nonempty (sp20) := inferInstance
  exact h421
private theorem fact184 : ¬(T1Space (sp9)) :=
  have _h424 : Nonempty (sp20) := condition183
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact185 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h427 : Nonempty (sp20) := condition183
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact186 : ¬(T2Space (sp9)) :=
  have _h430 : Nonempty (sp20) := condition183
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact187 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic13 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact188 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic13 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact189 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic13 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact190 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic13 _ _ fact13 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact191 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic13 _ _ fact16 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact192 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic13 _ _ fact25 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact193 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic13 _ _ fact27 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact194 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic13 _ _ fact33 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact195 : CompactSpace (sp9) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact196 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic13 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact197 : ¬(PrespectralSpace (sp9)) :=
  propLogic13 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact198 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic13 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact199 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic13 _ _ fact41 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact200 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h459 : Nonempty (sp20) := condition183
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact201 : ¬(Finite (sp9)) :=
  propLogic13 _ _ fact46 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact202 : ¬(Countable (sp9)) :=
  propLogic13 _ _ fact49 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact203 : ¬(FirstCountableTopology (sp9)) :=
  propLogic13 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact204 : ¬(SecondCountableTopology (sp9)) :=
  propLogic13 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact205 : ¬(BaireSpace (sp9)) :=
  propLogic13 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact206 : T0Space (sp9) :=
  propLogic15 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact207 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact750 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact208 : ¬(T1Space (sp58)) :=
  propLogic29 _ _ _ Shared02.fact753 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact209 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic29 _ _ _ Shared00.fact852 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact210 : ¬(T2Space (sp58)) :=
  propLogic29 _ _ _ Shared00.fact858 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact211 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact739 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact212 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact747 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact213 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact748 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact214 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic21 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact215 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic21 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact216 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic21 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact217 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic21 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact218 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic21 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact219 : ¬(CompactSpace (sp58)) :=
  propLogic21 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact220 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact221 : ¬(PrespectralSpace (sp58)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact222 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact223 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic68 _ _ _ fact222 Shared02.fact1016 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic21 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact226 : ¬(Finite (sp58)) :=
  propLogic21 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact227 : ¬(Countable (sp58)) :=
  propLogic21 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact228 : ¬(FirstCountableTopology (sp58)) :=
  propLogic21 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact229 : ¬(SecondCountableTopology (sp58)) :=
  propLogic21 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact230 : ¬(BaireSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact731 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact231 : T0Space (sp58) :=
  propLogic68 _ _ _ fact19 Shared02.fact746 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact232 : TopologyByExample.TDSpace (sp59) :=
  propLogic68 _ _ _ fact14 Shared03.fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact233 : ¬(T1Space (sp59)) :=
  propLogic29 _ _ _ Shared03.fact279 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact273 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact235 : ¬(T2Space (sp59)) :=
  propLogic29 _ _ _ Shared03.fact280 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact236 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact88 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact237 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact276 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact238 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact277 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact239 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic21 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact240 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic21 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact241 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic21 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact242 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic21 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact243 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic21 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact244 : ¬(CompactSpace (sp59)) :=
  propLogic21 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact245 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact246 : ¬(PrespectralSpace (sp59)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact247 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic68 _ _ _ fact222 Shared03.fact269 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact248 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic21 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact250 : ¬(Finite (sp59)) :=
  propLogic21 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact251 : ¬(Countable (sp59)) :=
  propLogic21 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact252 : ¬(FirstCountableTopology (sp59)) :=
  propLogic21 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact253 : ¬(SecondCountableTopology (sp59)) :=
  propLogic21 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact254 : ¬(BaireSpace (sp59)) :=
  propLogic29 _ _ _ Shared03.fact267 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact255 : T0Space (sp59) :=
  propLogic68 _ _ _ fact19 Shared03.fact133 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact256 : TopologyByExample.TDSpace (sp40) :=
  propLogic68 _ _ _ fact14 Shared03.fact346 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact257 : ¬(T1Space (sp40)) :=
  propLogic29 _ _ _ Shared03.fact349 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact258 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact339 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact259 : ¬(T2Space (sp40)) :=
  propLogic29 _ _ _ Shared03.fact350 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact260 : TopologyByExample.DSpace (sp40) :=
  propLogic68 _ _ _ fact85 Shared03.fact331 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact261 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact351 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact262 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact345 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact263 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic21 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic21 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact265 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic21 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact266 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic21 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact267 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic21 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact268 : ¬(CompactSpace (sp40)) :=
  propLogic21 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact269 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact270 : ¬(PrespectralSpace (sp40)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact271 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic68 _ _ _ fact222 Shared03.fact324 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact272 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic21 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact274 : ¬(Finite (sp40)) :=
  propLogic21 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact275 : ¬(Countable (sp40)) :=
  propLogic21 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact276 : ¬(FirstCountableTopology (sp40)) :=
  propLogic21 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact277 : ¬(SecondCountableTopology (sp40)) :=
  propLogic21 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact278 : ¬(BaireSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact320 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact279 : T0Space (sp40) :=
  propLogic68 _ _ _ fact19 Shared03.fact348 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact280 : TopologyByExample.TDSpace (sp64) :=
  propLogic23 _ _ _ fact14 Shared03.fact341 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact281 : T1Space (sp64) :=
  propLogic23 _ _ _ fact8 Shared03.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact282 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic22 _ _ _ Shared03.fact617 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact283 : ¬(T2Space (sp64)) :=
  propLogic22 _ _ _ Shared03.fact627 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact284 : TopologyByExample.DSpace (sp64) :=
  propLogic23 _ _ _ fact85 Shared03.fact309 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact285 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic22 _ _ _ Shared03.fact310 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact286 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic22 _ _ _ Shared03.fact311 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact287 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic22 _ _ _ Shared03.fact306 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact288 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic22 _ _ _ Shared03.fact342 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact289 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic22 _ _ _ Shared03.fact313 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact290 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic22 _ _ _ Shared03.fact312 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact291 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact292 : ¬(CompactSpace (sp64)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact293 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact294 : ¬(PrespectralSpace (sp64)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact295 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic23 _ _ _ fact222 Shared03.fact323 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic22 _ _ _ Shared03.fact631 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact298 : ¬(Finite (sp64)) :=
  propLogic22 _ _ _ Shared03.fact334 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact299 : ¬(Countable (sp64)) :=
  propLogic25 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact300 : ¬(FirstCountableTopology (sp64)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact301 : ¬(SecondCountableTopology (sp64)) :=
  propLogic25 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact302 : ¬(BaireSpace (sp64)) :=
  propLogic22 _ _ _ Shared03.fact319 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact303 : T0Space (sp64) :=
  propLogic23 _ _ _ fact19 Shared03.fact347 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact304 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic13 _ _ fact207 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nonempty (sp58) := by
  have h671 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h671
  have h670 : Nonempty (sp58) := inferInstance
  exact h670
private theorem fact306 : ¬(T1Space (sp32)) :=
  have _h672 : Nonempty (sp58) := condition305
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact307 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h675 : Nonempty (sp58) := condition305
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact308 : ¬(T2Space (sp32)) :=
  have _h678 : Nonempty (sp58) := condition305
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact309 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic13 _ _ fact211 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact310 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic13 _ _ fact212 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact311 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic13 _ _ fact213 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact312 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic13 _ _ fact214 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact313 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic13 _ _ fact215 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact314 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic13 _ _ fact216 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact315 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic13 _ _ fact217 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact316 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic13 _ _ fact218 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact317 : CompactSpace (sp32) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact318 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic13 _ _ fact220 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact319 : ¬(PrespectralSpace (sp32)) :=
  propLogic13 _ _ fact221 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact320 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic15 _ _ fact223 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic13 _ _ fact224 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h707 : Nonempty (sp58) := condition305
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact323 : ¬(Finite (sp32)) :=
  propLogic13 _ _ fact226 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact324 : ¬(Countable (sp32)) :=
  propLogic13 _ _ fact227 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact325 : ¬(FirstCountableTopology (sp32)) :=
  propLogic13 _ _ fact228 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact326 : ¬(SecondCountableTopology (sp32)) :=
  propLogic13 _ _ fact229 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact327 : ¬(BaireSpace (sp32)) :=
  propLogic13 _ _ fact230 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact328 : T0Space (sp32) :=
  propLogic15 _ _ fact231 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact329 : TopologyByExample.TDSpace (sp42) :=
  propLogic15 _ _ fact280 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition330 : Nonempty (sp64) := by
  have h725 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h725
  have h724 : Nonempty (sp64) := inferInstance
  exact h724
private theorem fact331 : ¬(T1Space (sp42)) :=
  have _h726 : Nonempty (sp64) := condition330
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact332 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h729 : Nonempty (sp64) := condition330
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact333 : ¬(T2Space (sp42)) :=
  have _h732 : Nonempty (sp64) := condition330
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact334 : TopologyByExample.DSpace (sp42) :=
  propLogic15 _ _ fact284 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact335 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic13 _ _ fact285 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact336 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic13 _ _ fact286 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact337 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic13 _ _ fact287 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact338 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic13 _ _ fact288 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact339 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic13 _ _ fact289 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact340 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic13 _ _ fact290 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact341 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic13 _ _ fact291 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact342 : CompactSpace (sp42) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact343 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic13 _ _ fact293 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact344 : ¬(PrespectralSpace (sp42)) :=
  propLogic13 _ _ fact294 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact345 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic15 _ _ fact295 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact346 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic13 _ _ fact296 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h761 : Nonempty (sp64) := condition330
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact348 : ¬(Finite (sp42)) :=
  propLogic13 _ _ fact298 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact349 : ¬(Countable (sp42)) :=
  propLogic13 _ _ fact299 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact350 : ¬(FirstCountableTopology (sp42)) :=
  propLogic13 _ _ fact300 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact351 : ¬(SecondCountableTopology (sp42)) :=
  propLogic13 _ _ fact301 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact352 : ¬(BaireSpace (sp42)) :=
  propLogic13 _ _ fact302 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact353 : T0Space (sp42) :=
  propLogic15 _ _ fact303 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact354 : TopologyByExample.TDSpace (sp46) :=
  propLogic15 _ _ Shared03.fact233 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact355 : ¬(T1Space (sp46)) :=
  have _h778 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h781 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact357 : ¬(T2Space (sp46)) :=
  have _h784 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact358 : TopologyByExample.DSpace (sp46) :=
  propLogic15 _ _ Shared03.fact254 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact359 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic15 _ _ Shared03.fact264 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact360 : TopologyByExample.SoberSpace (sp46) :=
  propLogic15 _ _ Shared03.fact249 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact361 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic13 _ _ Shared03.fact230 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic13 _ _ Shared03.fact259 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic13 _ _ Shared03.fact235 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic13 _ _ Shared03.fact234 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact365 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic13 _ _ Shared03.fact250 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact366 : CompactSpace (sp46) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact367 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic13 _ _ Shared03.fact247 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact368 : ¬(PrespectralSpace (sp46)) :=
  propLogic13 _ _ Shared03.fact248 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact369 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic15 _ _ Shared03.fact240 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic13 _ _ Shared03.fact258 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h813 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact372 : ¬(Finite (sp46)) :=
  propLogic13 _ _ Shared03.fact256 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact373 : ¬(Countable (sp46)) :=
  propLogic13 _ _ Shared03.fact253 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact374 : ¬(FirstCountableTopology (sp46)) :=
  propLogic13 _ _ Shared03.fact257 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact375 : ¬(SecondCountableTopology (sp46)) :=
  propLogic13 _ _ Shared03.fact260 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact376 : ¬(BaireSpace (sp46)) :=
  propLogic13 _ _ Shared03.fact238 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact377 : T0Space (sp46) :=
  propLogic15 _ _ Shared03.fact261 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact378 : TopologyByExample.TDSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact270 Shared02.fact795 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(T1Space (sp33)) :=
  propLogic22 _ _ _ Shared02.fact798 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic22 _ _ _ Shared02.fact788 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(T2Space (sp33)) :=
  propLogic22 _ _ _ Shared02.fact800 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic22 _ _ _ Shared02.fact781 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic22 _ _ _ Shared02.fact801 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic22 _ _ _ Shared02.fact794 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic25 _ _ _ Shared02.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact283 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact264 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact271 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact389 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact275 Shared02.fact775 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(CompactSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact273 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact391 : LocallyCompactSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact274 Shared02.fact789 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(PrespectralSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact263 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact393 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic22 _ _ _ Shared02.fact769 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact282 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact262 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(Finite (sp33)) :=
  propLogic25 _ _ _ Shared02.fact280 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact397 : ¬(Countable (sp33)) :=
  propLogic25 _ _ _ Shared02.fact278 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact398 : FirstCountableTopology (sp33) :=
  propLogic23 _ _ _ Shared02.fact281 Shared02.fact785 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact399 : ¬(SecondCountableTopology (sp33)) :=
  propLogic25 _ _ _ Shared02.fact284 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(BaireSpace (sp33)) :=
  propLogic22 _ _ _ Shared02.fact763 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact401 : T0Space (sp33) :=
  propLogic23 _ _ _ Shared02.fact286 Shared02.fact797 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic13 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact403 : ¬(T1Space (sp7)) :=
  have _h878 : Nonempty (sp20) := condition183
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact404 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h881 : Nonempty (sp20) := condition183
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact405 : ¬(T2Space (sp7)) :=
  have _h884 : Nonempty (sp20) := condition183
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact406 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic13 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact407 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic13 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact408 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic13 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact409 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic12 _ _ fact13 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact410 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic27 _ _ _ fact16 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact411 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic13 _ _ fact25 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact412 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic13 _ _ fact27 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact413 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic13 _ _ fact33 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact414 : ¬(CompactSpace (sp7)) :=
  propLogic13 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact415 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic13 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact416 : ¬(PrespectralSpace (sp7)) :=
  propLogic13 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact417 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic13 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic13 _ _ fact41 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h913 : Nonempty (sp20) := condition183
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact420 : ¬(Finite (sp7)) :=
  propLogic13 _ _ fact46 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact421 : ¬(Countable (sp7)) :=
  propLogic13 _ _ fact49 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact422 : ¬(FirstCountableTopology (sp7)) :=
  propLogic13 _ _ fact52 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact423 : ¬(SecondCountableTopology (sp7)) :=
  propLogic13 _ _ fact54 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact424 : BaireSpace (sp7) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact425 : T0Space (sp7) :=
  propLogic15 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact426 : TopologyByExample.TDSpace (sp13) :=
  propLogic69 _ _ _ fact14 Shared01.fact531 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact427 : ¬(T1Space (sp13)) :=
  propLogic71 _ _ _ Shared01.fact534 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact428 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic71 _ _ _ Shared01.fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : ¬(T2Space (sp13)) :=
  propLogic71 _ _ _ Shared01.fact535 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic71 _ _ _ Shared01.fact515 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact431 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic71 _ _ _ Shared01.fact536 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic71 _ _ _ Shared01.fact529 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact433 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic70 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact434 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic70 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact435 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic70 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact436 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic70 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact437 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic70 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact438 : ¬(CompactSpace (sp13)) :=
  propLogic70 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact439 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic70 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact440 : ¬(PrespectralSpace (sp13)) :=
  propLogic70 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact441 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic71 _ _ _ Shared01.fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact442 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic70 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic70 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : ¬(Finite (sp13)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : ¬(Countable (sp13)) :=
  propLogic70 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : ¬(FirstCountableTopology (sp13)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : ¬(SecondCountableTopology (sp13)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : BaireSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact449 : BaireSpace (sp13) :=
  propLogic69 _ _ _ fact448 Shared01.fact501 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : T0Space (sp13) :=
  propLogic69 _ _ _ fact19 Shared01.fact532 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact451 : TopologyByExample.TDSpace (sp29) :=
  propLogic69 _ _ _ fact14 Shared01.fact638 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact452 : ¬(T1Space (sp29)) :=
  propLogic71 _ _ _ Shared01.fact641 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact453 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact633 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact454 : ¬(T2Space (sp29)) :=
  propLogic71 _ _ _ Shared01.fact643 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact455 : TopologyByExample.DSpace (sp29) :=
  propLogic69 _ _ _ fact85 Shared01.fact630 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact456 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact644 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact457 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact635 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact458 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic70 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact459 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic70 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact460 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic70 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact461 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic70 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact462 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic70 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact463 : ¬(CompactSpace (sp29)) :=
  propLogic70 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact464 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic70 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact465 : ¬(PrespectralSpace (sp29)) :=
  propLogic70 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact466 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic71 _ _ _ Shared01.fact622 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact467 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic70 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact468 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic70 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact469 : ¬(Finite (sp29)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact470 : ¬(Countable (sp29)) :=
  propLogic70 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact471 : ¬(FirstCountableTopology (sp29)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact472 : ¬(SecondCountableTopology (sp29)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact473 : BaireSpace (sp29) :=
  propLogic69 _ _ _ fact448 Shared01.fact620 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact474 : T0Space (sp29) :=
  propLogic69 _ _ _ fact19 Shared01.fact639 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact475 : TopologyByExample.TDSpace (sp37) :=
  propLogic69 _ _ _ fact14 Shared01.fact606 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : T1Space (sp37) :=
  propLogic69 _ _ _ fact8 Shared01.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic71 _ _ _ Shared01.fact600 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact478 : ¬(T2Space (sp37)) :=
  propLogic71 _ _ _ Shared01.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact479 : TopologyByExample.DSpace (sp37) :=
  propLogic69 _ _ _ fact85 Shared01.fact597 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic71 _ _ _ Shared01.fact610 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact481 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic71 _ _ _ Shared01.fact605 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact482 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic70 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact483 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic70 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact484 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic70 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact485 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic70 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact486 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic70 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact487 : ¬(CompactSpace (sp37)) :=
  propLogic70 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact488 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic70 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact489 : ¬(PrespectralSpace (sp37)) :=
  propLogic70 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact490 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic71 _ _ _ Shared01.fact591 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact491 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic70 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact492 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic70 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact493 : ¬(Finite (sp37)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact494 : ¬(Countable (sp37)) :=
  propLogic70 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact495 : ¬(FirstCountableTopology (sp37)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : ¬(SecondCountableTopology (sp37)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : BaireSpace (sp37) :=
  propLogic69 _ _ _ fact448 Shared01.fact589 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact498 : T0Space (sp37) :=
  propLogic69 _ _ _ fact19 Shared01.fact607 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact499 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic22 _ _ _ Shared01.fact769 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact500 : ¬(T1Space (sp35)) :=
  propLogic22 _ _ _ Shared01.fact772 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact501 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic22 _ _ _ Shared01.fact767 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact502 : ¬(T2Space (sp35)) :=
  propLogic22 _ _ _ Shared01.fact774 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact503 : TopologyByExample.DSpace (sp35) :=
  propLogic23 _ _ _ fact85 Shared01.fact764 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact504 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact505 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic23 _ _ _ fact504 Shared01.fact775 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact506 : TopologyByExample.SoberSpace (sp35) :=
  propLogic23 _ _ _ fact28 Shared01.fact768 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact507 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact508 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic25 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact509 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic25 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact510 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact511 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact512 : ¬(CompactSpace (sp35)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact513 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact514 : ¬(PrespectralSpace (sp35)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact515 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic22 _ _ _ Shared01.fact762 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact516 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact517 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic25 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact518 : ¬(Finite (sp35)) :=
  propLogic25 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact519 : ¬(Countable (sp35)) :=
  propLogic25 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact520 : ¬(FirstCountableTopology (sp35)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact521 : ¬(SecondCountableTopology (sp35)) :=
  propLogic25 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact522 : BaireSpace (sp35) :=
  propLogic23 _ _ _ fact448 Shared01.fact761 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact523 : T0Space (sp35) :=
  propLogic23 _ _ _ fact19 Shared01.fact770 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact524 : TopologyByExample.TDSpace (sp49) :=
  propLogic6 _ _ _ fact14 Shared03.fact539 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact525 : ¬(T1Space (sp49)) :=
  have _h1126 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1127 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic29 _ _ _ Shared02.fact556 («conditional_rule.product-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact526 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h1130 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1131 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic83 _ _ _ Shared00.fact333 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact527 : ¬(T2Space (sp49)) :=
  have _h1134 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1135 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic29 _ _ _ Shared00.fact340 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact528 : TopologyByExample.DSpace (sp49) :=
  propLogic6 _ _ _ fact85 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact529 : TopologyByExample.SoberSpace (sp49) :=
  propLogic6 _ _ _ fact28 Shared03.fact513 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact530 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact531 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h1144 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1145 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact12 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact532 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h1148 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1149 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic53 _ _ _ _ _ fact15 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact533 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h1152 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1153 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact24 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact534 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h1156 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1157 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact26 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact535 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  have _h1160 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1161 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact32 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact536 : ¬(CompactSpace (sp49)) :=
  have _h1164 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1165 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact35 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact537 : ¬(LocallyCompactSpace (sp49)) :=
  have _h1168 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1169 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic56 _ _ _ fact31 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact538 : ¬(PrespectralSpace (sp49)) :=
  have _h1172 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1173 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact23 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact539 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h1176 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1177 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ _ _ Shared03.fact519 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact540 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h1180 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1181 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact40 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact541 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h1184 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1185 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact22 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact542 : ¬(Finite (sp49)) :=
  have _h1188 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1189 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact45 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact543 : ¬(Countable (sp49)) :=
  have _h1192 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1193 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ fact48 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact544 : ¬(FirstCountableTopology (sp49)) :=
  have _h1196 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic26 _ _ fact51 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact545 : ¬(SecondCountableTopology (sp49)) :=
  have _h1199 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic26 _ _ fact53 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact546 : BaireSpace (sp49) :=
  have _h1202 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1203 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic57 _ _ _ _ _ _ _ fact448 Shared03.fact510 Shared03.fact514 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact547 : T0Space (sp49) :=
  propLogic6 _ _ _ fact19 Shared03.fact538 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact548 : TopologyByExample.TDSpace (sp54) :=
  propLogic34 _ _ _ fact14 Shared03.fact495 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact549 : T1Space (sp54) :=
  propLogic34 _ _ _ fact8 Shared03.fact486 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact550 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1212 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic65 _ _ _ Shared02.fact498 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact551 : ¬(T2Space (sp54)) :=
  have _h1216 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1217 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact516 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact552 : TopologyByExample.DSpace (sp54) :=
  propLogic34 _ _ _ fact85 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact553 : TopologyByExample.SoberSpace (sp54) :=
  propLogic34 _ _ _ fact28 Shared02.fact622 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact554 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic0 _ _ fact553 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact555 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h1226 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1227 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact458 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact556 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h1230 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1231 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic88 _ _ _ _ _ Shared02.fact503 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact557 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h1234 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1235 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact463 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact558 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h1238 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1239 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact462 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact559 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  have _h1242 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1243 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic25 _ _ _ fact32 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact560 : ¬(CompactSpace (sp54)) :=
  have _h1246 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1247 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic25 _ _ _ fact35 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact561 : ¬(LocallyCompactSpace (sp54)) :=
  have _h1250 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1251 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic99 _ _ _ fact31 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact562 : ¬(PrespectralSpace (sp54)) :=
  have _h1254 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1255 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic25 _ _ _ fact23 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact563 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h1258 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1259 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic64 _ _ _ _ _ Shared03.fact478 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact564 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h1262 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1263 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact501 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact565 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1266 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1267 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact456 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact566 : ¬(Finite (sp54)) :=
  have _h1270 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1271 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact491 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact567 : ¬(Countable (sp54)) :=
  have _h1274 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1275 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact486 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact568 : ¬(FirstCountableTopology (sp54)) :=
  have _h1278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ fact51 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact569 : ¬(SecondCountableTopology (sp54)) :=
  have _h1281 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ fact53 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact570 : BaireSpace (sp54) :=
  have _h1284 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1285 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic63 _ _ _ _ _ _ _ fact448 Shared03.fact482 Shared02.fact623 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact571 : T0Space (sp54) :=
  propLogic34 _ _ _ fact19 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact572 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic77 _ _ fact181 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact573 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic77 _ _ fact187 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact574 : ¬(T1Space (sp1)) :=
  propLogic18 _ _ fact573 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact575 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic77 _ _ fact198 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact576 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic18 _ _ fact575 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact577 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact578 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h1304 : Nonempty (sp20) := condition183
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp20)))
private theorem fact579 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic26 _ _ fact578 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact580 : ¬(T2Space (sp1)) :=
  propLogic20 _ _ _ fact577 fact579 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact581 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic77 _ _ fact188 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact582 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic77 _ _ fact189 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic26 _ _ fact190 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact191 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact585 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic77 _ _ fact192 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic77 _ _ fact193 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact587 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic77 _ _ fact194 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact588 : CompactSpace (sp1) :=
  propLogic45 _ _ fact195 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact589 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic77 _ _ fact196 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact590 : ¬(PrespectralSpace (sp1)) :=
  propLogic77 _ _ fact197 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact591 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic77 _ _ fact199 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact592 : LocallyPathConnectedSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp9)))
private theorem fact593 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact592 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact594 : CountablyCompactSpace (sp9) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp20)))
private theorem fact595 : CountablyCompactSpace (sp1) :=
  propLogic45 _ _ fact594 («conditional_rule.closed-extension-countably-compact» (X := (sp9)))
private theorem fact596 : ¬(FirstCountableTopology (sp1)) :=
  propLogic77 _ _ fact203 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact597 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic35 _ _ _ fact595 fact596 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact598 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic35 _ _ _ fact593 fact597 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact599 : ¬(Finite (sp1)) :=
  propLogic77 _ _ fact201 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact600 : ¬(Countable (sp1)) :=
  propLogic77 _ _ fact202 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact601 : ¬(SecondCountableTopology (sp1)) :=
  propLogic77 _ _ fact204 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact602 : BaireSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact603 : T0Space (sp1) :=
  propLogic45 _ _ fact206 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact604 : TopologyByExample.TDSpace (sp25) :=
  propLogic15 _ _ fact548 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition605 : Nonempty (sp54) := by
  have h1358 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h1358
  have h1359 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1359
  have h1357 : Nonempty (sp54) := inferInstance
  exact h1357
private theorem fact606 : ¬(T1Space (sp25)) :=
  have _h1360 : Nonempty (sp54) := condition605
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact607 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1363 : Nonempty (sp54) := condition605
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact608 : ¬(T2Space (sp25)) :=
  have _h1366 : Nonempty (sp54) := condition605
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact609 : TopologyByExample.DSpace (sp25) :=
  propLogic15 _ _ fact552 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact610 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic15 _ _ fact554 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact611 : TopologyByExample.SoberSpace (sp25) :=
  propLogic15 _ _ fact553 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact612 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic13 _ _ fact555 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact613 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic13 _ _ fact556 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic13 _ _ fact557 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact615 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic13 _ _ fact558 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact616 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic13 _ _ fact559 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact617 : CompactSpace (sp25) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact618 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic13 _ _ fact561 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact619 : ¬(PrespectralSpace (sp25)) :=
  propLogic13 _ _ fact562 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact620 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic13 _ _ fact563 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact621 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic13 _ _ fact564 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact622 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1395 : Nonempty (sp54) := condition605
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact623 : ¬(Finite (sp25)) :=
  propLogic13 _ _ fact566 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact624 : ¬(Countable (sp25)) :=
  propLogic13 _ _ fact567 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact625 : ¬(FirstCountableTopology (sp25)) :=
  propLogic13 _ _ fact568 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact626 : ¬(SecondCountableTopology (sp25)) :=
  propLogic13 _ _ fact569 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact627 : BaireSpace (sp25) :=
  propLogic15 _ _ fact570 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact628 : T0Space (sp25) :=
  propLogic15 _ _ fact571 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact629 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic13 _ _ fact207 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact630 : ¬(T1Space (sp31)) :=
  have _h1412 : Nonempty (sp58) := condition305
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact631 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1415 : Nonempty (sp58) := condition305
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact632 : ¬(T2Space (sp31)) :=
  have _h1418 : Nonempty (sp58) := condition305
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact633 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic13 _ _ fact211 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact634 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic13 _ _ fact212 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact635 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic13 _ _ fact213 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact636 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic12 _ _ fact214 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact637 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic27 _ _ _ fact215 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact638 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic13 _ _ fact216 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact639 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic13 _ _ fact217 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact640 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic13 _ _ fact218 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact641 : ¬(CompactSpace (sp31)) :=
  propLogic13 _ _ fact219 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact642 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic13 _ _ fact220 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact643 : ¬(PrespectralSpace (sp31)) :=
  propLogic13 _ _ fact221 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact644 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic15 _ _ fact223 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact645 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic13 _ _ fact224 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact646 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1447 : Nonempty (sp58) := condition305
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact647 : ¬(Finite (sp31)) :=
  propLogic13 _ _ fact226 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact648 : ¬(Countable (sp31)) :=
  propLogic13 _ _ fact227 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact649 : ¬(FirstCountableTopology (sp31)) :=
  propLogic13 _ _ fact228 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact650 : ¬(SecondCountableTopology (sp31)) :=
  propLogic13 _ _ fact229 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact651 : BaireSpace (sp31) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact652 : T0Space (sp31) :=
  propLogic15 _ _ fact231 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact653 : TopologyByExample.TDSpace (sp45) :=
  propLogic23 _ _ _ fact14 Shared03.fact584 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact654 : ¬(T1Space (sp45)) :=
  propLogic22 _ _ _ Shared03.fact587 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact655 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact576 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact656 : ¬(T2Space (sp45)) :=
  propLogic22 _ _ _ Shared03.fact589 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact657 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact567 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact658 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact575 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact659 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact582 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact660 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact661 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact569 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact662 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic25 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact663 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact664 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact665 : ¬(CompactSpace (sp45)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact666 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact667 : ¬(PrespectralSpace (sp45)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact668 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic23 _ _ _ fact222 Shared02.fact144 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact597 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact671 : ¬(Finite (sp45)) :=
  propLogic22 _ _ _ Shared03.fact570 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact672 : ¬(Countable (sp45)) :=
  propLogic22 _ _ _ Shared03.fact565 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact673 : ¬(FirstCountableTopology (sp45)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact674 : ¬(SecondCountableTopology (sp45)) :=
  propLogic22 _ _ _ Shared03.fact580 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact675 : BaireSpace (sp45) :=
  propLogic23 _ _ _ fact448 Shared02.fact141 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact676 : T0Space (sp45) :=
  propLogic23 _ _ _ fact19 Shared03.fact574 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact677 : TopologyByExample.TDSpace (sp41) :=
  propLogic68 _ _ _ fact14 Shared01.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact678 : ¬(T1Space (sp41)) :=
  propLogic29 _ _ _ Shared01.fact464 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact679 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic29 _ _ _ Shared01.fact454 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact680 : ¬(T2Space (sp41)) :=
  propLogic29 _ _ _ Shared01.fact465 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact681 : TopologyByExample.DSpace (sp41) :=
  propLogic68 _ _ _ fact85 Shared01.fact448 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact682 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic29 _ _ _ Shared01.fact466 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact683 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic29 _ _ _ Shared01.fact460 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact684 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic21 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact685 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic21 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact686 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic21 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact687 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic21 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact688 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic21 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact689 : ¬(CompactSpace (sp41)) :=
  propLogic21 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact690 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact691 : ¬(PrespectralSpace (sp41)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact692 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic68 _ _ _ fact222 Shared01.fact438 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact693 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic21 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact694 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact695 : ¬(Finite (sp41)) :=
  propLogic21 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact696 : ¬(Countable (sp41)) :=
  propLogic21 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact697 : ¬(FirstCountableTopology (sp41)) :=
  propLogic21 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact698 : ¬(SecondCountableTopology (sp41)) :=
  propLogic21 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact699 : BaireSpace (sp41) :=
  propLogic68 _ _ _ fact448 Shared01.fact434 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact700 : T0Space (sp41) :=
  propLogic68 _ _ _ fact19 Shared01.fact463 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact701 : TopologyByExample.TDSpace (sp65) :=
  propLogic23 _ _ _ fact14 Shared03.fact679 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact702 : T1Space (sp65) :=
  propLogic23 _ _ _ fact8 Shared03.fact638 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact703 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic22 _ _ _ Shared03.fact676 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact704 : ¬(T2Space (sp65)) :=
  propLogic22 _ _ _ Shared03.fact690 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact705 : TopologyByExample.DSpace (sp65) :=
  propLogic23 _ _ _ fact85 Shared03.fact639 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact706 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic22 _ _ _ Shared03.fact640 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact707 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic22 _ _ _ Shared03.fact641 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact708 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic22 _ _ _ Shared03.fact634 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact709 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic22 _ _ _ Shared03.fact680 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact710 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic22 _ _ _ Shared03.fact643 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact711 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic22 _ _ _ Shared03.fact642 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact712 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact713 : ¬(CompactSpace (sp65)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact714 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact715 : ¬(PrespectralSpace (sp65)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact716 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic23 _ _ _ fact222 Shared01.fact437 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact717 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact718 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic22 _ _ _ Shared03.fact694 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact719 : ¬(Finite (sp65)) :=
  propLogic22 _ _ _ Shared03.fact673 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact720 : ¬(Countable (sp65)) :=
  propLogic22 _ _ _ Shared03.fact667 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact721 : ¬(FirstCountableTopology (sp65)) :=
  propLogic22 _ _ _ Shared03.fact633 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact722 : ¬(SecondCountableTopology (sp65)) :=
  propLogic22 _ _ _ Shared03.fact672 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact723 : BaireSpace (sp65) :=
  propLogic23 _ _ _ fact448 Shared03.fact645 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact724 : T0Space (sp65) :=
  propLogic23 _ _ _ fact19 Shared03.fact686 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact725 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic29 _ _ _ Shared03.fact684 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact726 : ¬(T1Space (sp60)) :=
  propLogic29 _ _ _ Shared03.fact688 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact727 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic29 _ _ _ Shared01.fact766 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact728 : ¬(T2Space (sp60)) :=
  propLogic29 _ _ _ Shared01.fact773 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact729 : TopologyByExample.DSpace (sp60) :=
  propLogic68 _ _ _ fact85 Shared03.fact670 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact730 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic68 _ _ _ fact504 Shared03.fact650 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact731 : TopologyByExample.SoberSpace (sp60) :=
  propLogic68 _ _ _ fact28 Shared03.fact649 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact732 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic21 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact733 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic21 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact734 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic21 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact735 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic21 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact736 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic21 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact737 : ¬(CompactSpace (sp60)) :=
  propLogic21 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact738 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic21 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact739 : ¬(PrespectralSpace (sp60)) :=
  propLogic21 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact740 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic68 _ _ _ fact222 Shared00.fact864 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact741 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic21 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact742 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic21 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact743 : ¬(Finite (sp60)) :=
  propLogic21 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact744 : ¬(Countable (sp60)) :=
  propLogic21 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact745 : ¬(FirstCountableTopology (sp60)) :=
  propLogic21 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact746 : ¬(SecondCountableTopology (sp60)) :=
  propLogic21 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact747 : BaireSpace (sp60) :=
  propLogic68 _ _ _ fact448 Shared00.fact863 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact748 : T0Space (sp60) :=
  propLogic68 _ _ _ fact19 Shared03.fact669 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact749 : TopologyByExample.TDSpace (sp61) :=
  propLogic45 _ _ fact14 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact750 : ¬(T1Space (sp61)) :=
  have _h1656 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact751 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1659 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact752 : ¬(T2Space (sp61)) :=
  have _h1662 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact753 : TopologyByExample.DSpace (sp61) :=
  propLogic45 _ _ fact85 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact754 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic45 _ _ fact504 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact755 : TopologyByExample.SoberSpace (sp61) :=
  propLogic45 _ _ fact28 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact756 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic26 _ _ fact12 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.MisraE0)))
private theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic97 _ _ _ fact15 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic77 _ _ fact24 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic77 _ _ fact26 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact760 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic77 _ _ fact32 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact761 : ¬(CompactSpace (sp61)) :=
  propLogic77 _ _ fact35 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact762 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic77 _ _ fact31 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact763 : ¬(PrespectralSpace (sp61)) :=
  propLogic77 _ _ fact23 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact764 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic45 _ _ fact222 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic77 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1691 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact767 : ¬(Finite (sp61)) :=
  propLogic77 _ _ fact45 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact768 : ¬(Countable (sp61)) :=
  propLogic77 _ _ fact48 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact769 : ¬(FirstCountableTopology (sp61)) :=
  propLogic77 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact770 : ¬(SecondCountableTopology (sp61)) :=
  propLogic77 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact771 : BaireSpace (sp61) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact772 : T0Space (sp61) :=
  propLogic45 _ _ fact19 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact773 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic77 _ _ fact304 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact774 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic77 _ _ fact309 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact775 : ¬(T1Space (sp11)) :=
  propLogic18 _ _ fact774 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp11)))
private theorem fact776 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic77 _ _ fact310 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact777 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic2 _ _ fact776 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact778 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp32)))
private theorem fact779 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp32)) :=
  have _h1720 : Nonempty (sp58) := condition305
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact780 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic26 _ _ fact779 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp32)))
private theorem fact781 : ¬(T2Space (sp11)) :=
  propLogic20 _ _ _ fact778 fact780 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact782 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic77 _ _ fact311 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact783 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic26 _ _ fact312 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact784 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic97 _ _ _ fact313 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact785 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic77 _ _ fact314 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact786 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic77 _ _ fact315 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact787 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic77 _ _ fact316 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact788 : CompactSpace (sp11) :=
  propLogic45 _ _ fact317 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact789 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic77 _ _ fact318 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact790 : ¬(PrespectralSpace (sp11)) :=
  propLogic77 _ _ fact319 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact791 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic45 _ _ fact320 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact792 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic77 _ _ fact321 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact793 : LocallyPathConnectedSpace (sp11) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp32)))
private theorem fact794 : LocallyConnectedSpace (sp11) :=
  propLogic1 _ _ fact793 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact795 : CountablyCompactSpace (sp32) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp58)))
private theorem fact796 : CountablyCompactSpace (sp11) :=
  propLogic45 _ _ fact795 («conditional_rule.closed-extension-countably-compact» (X := (sp32)))
private theorem fact797 : ¬(FirstCountableTopology (sp11)) :=
  propLogic77 _ _ fact325 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact798 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic35 _ _ _ fact796 fact797 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact799 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic35 _ _ _ fact794 fact798 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact800 : ¬(Finite (sp11)) :=
  propLogic77 _ _ fact323 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact801 : ¬(Countable (sp11)) :=
  propLogic77 _ _ fact324 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact802 : ¬(SecondCountableTopology (sp11)) :=
  propLogic77 _ _ fact326 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact803 : BaireSpace (sp11) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact804 : T0Space (sp11) :=
  propLogic45 _ _ fact328 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact805 : TopologyByExample.TDSpace (sp43) :=
  propLogic15 _ _ fact701 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition806 : Nonempty (sp65) := by
  have h1774 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h1774
  have h1773 : Nonempty (sp65) := inferInstance
  exact h1773
private theorem fact807 : ¬(T1Space (sp43)) :=
  have _h1775 : Nonempty (sp65) := condition806
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact808 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1778 : Nonempty (sp65) := condition806
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact809 : ¬(T2Space (sp43)) :=
  have _h1781 : Nonempty (sp65) := condition806
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact810 : TopologyByExample.DSpace (sp43) :=
  propLogic15 _ _ fact705 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact811 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic13 _ _ fact706 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact812 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic13 _ _ fact707 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact813 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic13 _ _ fact708 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact814 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic13 _ _ fact709 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact815 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic13 _ _ fact710 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact816 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic13 _ _ fact711 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact817 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic13 _ _ fact712 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact818 : CompactSpace (sp43) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact819 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic13 _ _ fact714 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact820 : ¬(PrespectralSpace (sp43)) :=
  propLogic13 _ _ fact715 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact821 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic15 _ _ fact716 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact822 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic13 _ _ fact717 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact823 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1810 : Nonempty (sp65) := condition806
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact824 : ¬(Finite (sp43)) :=
  propLogic13 _ _ fact719 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact825 : ¬(Countable (sp43)) :=
  propLogic13 _ _ fact720 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact826 : ¬(FirstCountableTopology (sp43)) :=
  propLogic13 _ _ fact721 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact827 : ¬(SecondCountableTopology (sp43)) :=
  propLogic13 _ _ fact722 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact828 : BaireSpace (sp43) :=
  propLogic15 _ _ fact723 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact829 : T0Space (sp43) :=
  propLogic15 _ _ fact724 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact830 : TopologyByExample.TDSpace (sp63) :=
  propLogic15 _ _ fact14 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact831 : ¬(T1Space (sp63)) :=
  have _h1827 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact832 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1830 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact833 : ¬(T2Space (sp63)) :=
  have _h1833 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact834 : TopologyByExample.DSpace (sp63) :=
  propLogic15 _ _ fact85 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact835 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic15 _ _ fact504 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact836 : TopologyByExample.SoberSpace (sp63) :=
  propLogic15 _ _ fact28 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact837 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic13 _ _ fact12 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact838 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic13 _ _ fact15 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact839 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic13 _ _ fact24 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact840 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic13 _ _ fact26 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact841 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic13 _ _ fact32 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact842 : CompactSpace (sp63) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact843 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic13 _ _ fact31 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact844 : ¬(PrespectralSpace (sp63)) :=
  propLogic13 _ _ fact23 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact845 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic15 _ _ fact222 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact846 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic13 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact847 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1862 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact848 : ¬(Finite (sp63)) :=
  propLogic13 _ _ fact45 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact849 : ¬(Countable (sp63)) :=
  propLogic13 _ _ fact48 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact850 : ¬(FirstCountableTopology (sp63)) :=
  propLogic13 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact851 : ¬(SecondCountableTopology (sp63)) :=
  propLogic13 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact852 : BaireSpace (sp63) :=
  propLogic15 _ _ fact448 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact853 : T0Space (sp63) :=
  propLogic15 _ _ fact19 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact854 : TopologyByExample.TDSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact317 Shared00.fact402 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact855 : T1Space (sp55) :=
  propLogic23 _ _ _ Shared00.fact313 Shared00.fact392 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact856 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic22 _ _ _ Shared00.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact857 : ¬(T2Space (sp55)) :=
  propLogic22 _ _ _ Shared00.fact405 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact858 : TopologyByExample.DSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact314 Shared00.fact393 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact859 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact320 Shared00.fact406 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact860 : TopologyByExample.SoberSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact310 Shared00.fact401 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic25 _ _ _ Shared00.fact297 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact862 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic25 _ _ _ Shared00.fact318 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic25 _ _ _ Shared00.fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic25 _ _ _ Shared00.fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact865 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic25 _ _ _ Shared00.fact311 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact866 : ¬(CompactSpace (sp55)) :=
  propLogic25 _ _ _ Shared00.fact308 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact867 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic25 _ _ _ Shared00.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact868 : ¬(PrespectralSpace (sp55)) :=
  propLogic25 _ _ _ Shared00.fact309 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact869 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact306 Shared00.fact382 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact870 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic25 _ _ _ Shared00.fact316 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact871 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic22 _ _ _ Shared00.fact407 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact872 : ¬(Finite (sp55)) :=
  propLogic25 _ _ _ Shared00.fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact873 : Countable (sp55) :=
  propLogic23 _ _ _ Shared00.fact312 Shared00.fact391 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact874 : ¬(FirstCountableTopology (sp55)) :=
  propLogic22 _ _ _ Shared00.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact875 : ¬(SecondCountableTopology (sp55)) :=
  propLogic22 _ _ _ Shared00.fact400 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact876 : BaireSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact302 Shared00.fact380 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact877 : T0Space (sp55) :=
  propLogic23 _ _ _ Shared00.fact319 Shared00.fact404 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact878 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic22 _ _ _ Shared01.fact755 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact879 : ¬(T1Space (sp30)) :=
  propLogic22 _ _ _ Shared01.fact758 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic22 _ _ _ Shared01.fact748 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact881 : ¬(T2Space (sp30)) :=
  propLogic22 _ _ _ Shared01.fact759 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact882 : TopologyByExample.DSpace (sp30) :=
  propLogic23 _ _ _ Shared02.fact279 Shared01.fact744 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact883 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic23 _ _ _ Shared02.fact287 Shared01.fact760 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact884 : TopologyByExample.SoberSpace (sp30) :=
  propLogic23 _ _ _ Shared02.fact285 Shared01.fact754 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact885 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic25 _ _ _ Shared02.fact257 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic25 _ _ _ Shared02.fact283 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic25 _ _ _ Shared02.fact264 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic25 _ _ _ Shared02.fact271 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact889 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic23 _ _ _ Shared02.fact275 Shared01.fact742 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact890 : ¬(CompactSpace (sp30)) :=
  propLogic25 _ _ _ Shared02.fact273 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact891 : LocallyCompactSpace (sp30) :=
  propLogic23 _ _ _ Shared02.fact274 Shared01.fact749 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact892 : ¬(PrespectralSpace (sp30)) :=
  propLogic25 _ _ _ Shared02.fact263 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact893 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic22 _ _ _ Shared01.fact736 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact894 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic25 _ _ _ Shared02.fact282 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact895 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic25 _ _ _ Shared02.fact262 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact896 : ¬(Finite (sp30)) :=
  propLogic25 _ _ _ Shared02.fact280 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact897 : ¬(Countable (sp30)) :=
  propLogic25 _ _ _ Shared02.fact278 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact898 : FirstCountableTopology (sp30) :=
  propLogic23 _ _ _ Shared02.fact281 Shared01.fact747 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact899 : ¬(SecondCountableTopology (sp30)) :=
  propLogic25 _ _ _ Shared02.fact284 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact900 : BaireSpace (sp30) :=
  propLogic23 _ _ _ Shared02.fact269 Shared01.fact729 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact901 : T0Space (sp30) :=
  propLogic23 _ _ _ Shared02.fact286 Shared01.fact757 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact902 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
private theorem fact903 : T2Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact902 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
private theorem fact904 : T1Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
private theorem fact905 : TopologyByExample.TDSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MichaelLine)))
private theorem fact906 : TopologyByExample.KCSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MichaelLine)))
private theorem fact907 : TopologyByExample.DSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact908 : TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact906 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MichaelLine)))
private theorem fact909 : TopologyByExample.SoberSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MichaelLine)))
private theorem fact910 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
private theorem fact911 : ¬(LocallyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact912 : ¬(AlexandrovDiscrete TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact911 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact913 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine) :=
  propLogic7 _ _ _ fact905 fact912 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MichaelLine)))
private theorem fact914 : ¬(TopologyByExample.CSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact911 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact915 : ¬(TopologyByExample.BSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact914 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact916 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine) :=
  propLogic36 _ _ _ fact909 fact911 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact917 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact918 : ¬(PrespectralSpace TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact911 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact919 : TopologyByExample.CoherentSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact906 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MichaelLine)))
private theorem fact920 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine) :=
  propLogic18 _ _ fact917 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact921 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
private theorem fact922 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MichaelLine) := TopologyByExample.HomeoGroups.michaelLine_not_compactOpenHomeoGroup
private theorem fact923 : ¬(Finite TopologyByExample.MichaelLine) :=
  propLogic18 _ _ fact922 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.MichaelLine)))
private theorem fact924 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
private theorem fact925 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic18 _ _ fact924 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
private theorem fact926 : ¬(Countable TopologyByExample.MichaelLine) :=
  propLogic2 _ _ fact925 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact927 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
private theorem fact928 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic18 _ _ fact925 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact929 : BaireSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instBaireSpace
private theorem fact930 : T0Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
private theorem fact931 : TopologyByExample.TDSpace (sp52) :=
  propLogic34 _ _ _ Shared00.fact317 Shared03.fact495 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact932 : T1Space (sp52) :=
  propLogic34 _ _ _ Shared00.fact313 Shared03.fact486 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition933 : Nonempty TopologyByExample.MetricFan := by
  have h2021 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h2021
private theorem fact934 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2022 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2023 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic65 _ _ _ Shared02.fact498 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact935 : ¬(T2Space (sp52)) :=
  have _h2026 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2027 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact516 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact936 : TopologyByExample.DSpace (sp52) :=
  propLogic34 _ _ _ Shared00.fact314 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact937 : TopologyByExample.SoberSpace (sp52) :=
  propLogic34 _ _ _ Shared00.fact310 Shared02.fact622 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact938 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic0 _ _ fact937 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact939 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h2036 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2037 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact458 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact940 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h2040 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2041 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic88 _ _ _ _ _ Shared02.fact503 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact941 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h2044 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2045 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact463 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact942 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h2048 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2049 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact462 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact943 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  have _h2052 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2053 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic25 _ _ _ Shared00.fact311 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact944 : ¬(CompactSpace (sp52)) :=
  have _h2056 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2057 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic25 _ _ _ Shared00.fact308 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact945 : ¬(LocallyCompactSpace (sp52)) :=
  have _h2060 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2061 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic99 _ _ _ Shared00.fact296 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact946 : ¬(PrespectralSpace (sp52)) :=
  have _h2064 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2065 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic25 _ _ _ Shared00.fact309 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact947 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h2068 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2069 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic64 _ _ _ _ _ Shared03.fact478 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact948 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h2072 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2073 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact501 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact949 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2076 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2077 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact456 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact950 : ¬(Finite (sp52)) :=
  have _h2080 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2081 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact491 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact951 : ¬(Countable (sp52)) :=
  have _h2084 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2085 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact486 («conditional_rule.product-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact952 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic1 _ _ Shared00.fact303 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact953 : FirstCountableTopology (sp52) :=
  propLogic34 _ _ _ fact952 Shared02.fact496 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact954 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic39 _ _ _ Shared00.fact312 fact952 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact955 : SecondCountableTopology (sp52) :=
  propLogic34 _ _ _ fact954 Shared02.fact495 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact956 : BaireSpace (sp52) :=
  have _h2096 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2097 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic63 _ _ _ _ _ _ _ Shared00.fact302 Shared03.fact482 Shared02.fact623 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact957 : T0Space (sp52) :=
  propLogic34 _ _ _ Shared00.fact319 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact958 : TopologyByExample.TDSpace (sp22) :=
  propLogic15 _ _ fact931 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition959 : Nonempty (sp52) := by
  have h2105 : Nonempty TopologyByExample.MetricFan := condition933
  let : Nonempty TopologyByExample.MetricFan := h2105
  have h2106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2106
  have h2104 : Nonempty (sp52) := inferInstance
  exact h2104
private theorem fact960 : ¬(T1Space (sp22)) :=
  have _h2107 : Nonempty (sp52) := condition959
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2110 : Nonempty (sp52) := condition959
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact962 : ¬(T2Space (sp22)) :=
  have _h2113 : Nonempty (sp52) := condition959
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact963 : TopologyByExample.DSpace (sp22) :=
  propLogic15 _ _ fact936 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact964 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic15 _ _ fact938 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact965 : TopologyByExample.SoberSpace (sp22) :=
  propLogic15 _ _ fact937 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact966 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic13 _ _ fact939 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact967 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic13 _ _ fact940 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact968 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic13 _ _ fact941 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact969 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic13 _ _ fact942 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact970 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic13 _ _ fact943 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact971 : CompactSpace (sp22) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact972 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic13 _ _ fact945 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact973 : ¬(PrespectralSpace (sp22)) :=
  propLogic13 _ _ fact946 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact974 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic13 _ _ fact947 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact975 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic13 _ _ fact948 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact976 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2142 : Nonempty (sp52) := condition959
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact977 : ¬(Finite (sp22)) :=
  propLogic13 _ _ fact950 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact978 : ¬(Countable (sp22)) :=
  propLogic13 _ _ fact951 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact979 : FirstCountableTopology (sp22) :=
  propLogic15 _ _ fact953 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact980 : SecondCountableTopology (sp22) :=
  propLogic15 _ _ fact955 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact981 : BaireSpace (sp22) :=
  propLogic15 _ _ fact956 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact982 : T0Space (sp22) :=
  propLogic15 _ _ fact957 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact983 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic70 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact984 : ¬(T1Space (sp3)) :=
  propLogic70 _ _ _ Shared03.fact625 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic70 _ _ _ Shared02.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact986 : ¬(T2Space (sp3)) :=
  propLogic70 _ _ _ Shared02.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact987 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic22 _ _ _ Shared00.fact817 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact988 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic71 _ _ _ fact987 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact989 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic22 _ _ _ Shared00.fact835 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact990 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic71 _ _ _ fact989 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact991 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic22 _ _ _ Shared00.fact828 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact992 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic71 _ _ _ fact991 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact993 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic70 _ _ _ Shared02.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition994 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2181 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2181
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h2182 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition994
  have _h2183 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic88 _ _ _ _ _ Shared02.fact503 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact996 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic22 _ _ _ fact995 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic71 _ _ _ fact996 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h2190 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition994
  have _h2191 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact463 («conditional_rule.product-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact999 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic22 _ _ _ fact998 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic71 _ _ _ fact999 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h2198 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition994
  have _h2199 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact462 («conditional_rule.product-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1002 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic22 _ _ _ fact1001 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic71 _ _ _ fact1002 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1004 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact297 Shared03.fact483 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1005 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact991 fact1004 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1006 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact69 fact1005 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1007 : ¬(CompactSpace (sp16)) :=
  propLogic25 _ _ _ Shared03.fact987 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1008 : ¬(CompactSpace (sp3)) :=
  propLogic71 _ _ _ fact1007 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1009 : LocallyCompactSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact296 Shared03.fact482 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1010 : LocallyCompactSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact990 fact1009 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1011 : LocallyCompactSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact68 fact1010 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1012 : PrespectralSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact295 Shared03.fact480 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1013 : PrespectralSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact1013 fact1012 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1014 : PrespectralSpace (sp3) :=
  propLogic69 _ _ _ Shared03.fact607 fact1013 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1015 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic22 _ _ _ Shared00.fact815 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1016 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic71 _ _ _ fact1015 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1017 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic25 _ _ _ Shared03.fact998 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic71 _ _ _ fact1017 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic70 _ _ _ Shared02.fact698 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1020 : ¬(Finite (sp3)) :=
  propLogic70 _ _ _ Shared02.fact82 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1021 : ¬(Countable (sp44)) :=
  have _h2240 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition994
  have _h2241 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact486 («conditional_rule.product-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1022 : ¬(Countable (sp16)) :=
  propLogic22 _ _ _ fact1021 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1023 : ¬(Countable (sp3)) :=
  propLogic71 _ _ _ fact1022 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1024 : FirstCountableTopology (sp16) :=
  propLogic23 _ _ _ Shared03.fact1020 Shared00.fact820 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1025 : FirstCountableTopology (sp3) :=
  propLogic69 _ _ _ Shared03.fact615 fact1024 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1026 : SecondCountableTopology (sp16) :=
  propLogic23 _ _ _ Shared03.fact1025 Shared00.fact824 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1027 : SecondCountableTopology (sp3) :=
  propLogic69 _ _ _ Shared03.fact614 fact1026 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1028 : BaireSpace (sp16) :=
  propLogic23 _ _ _ Shared02.fact226 Shared00.fact814 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1029 : BaireSpace (sp3) :=
  propLogic69 _ _ _ Shared01.fact412 fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1030 : T0Space (sp16) :=
  propLogic23 _ _ _ Shared03.fact1004 Shared00.fact831 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1031 : T0Space (sp3) :=
  propLogic69 _ _ _ Shared03.fact129 fact1030 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact1032 : TopologyByExample.TDSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact1028 Shared00.fact830 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1033 : ¬(T1Space (sp16)) :=
  propLogic25 _ _ _ Shared02.fact248 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1034 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic25 _ _ _ Shared02.fact238 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1035 : ¬(T2Space (sp16)) :=
  propLogic25 _ _ _ Shared02.fact249 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1036 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h2271 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition994
  have _h2272 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact458 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic22 _ _ _ fact1036 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1038 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic25 _ _ _ Shared02.fact237 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1039 : ¬(Finite (sp16)) :=
  propLogic25 _ _ _ Shared03.fact1018 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1040 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic25 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1041 : ¬(T1Space (sp15)) :=
  propLogic25 _ _ _ Shared03.fact625 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic25 _ _ _ Shared02.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1043 : ¬(T2Space (sp15)) :=
  propLogic25 _ _ _ Shared02.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1044 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic22 _ _ _ Shared00.fact817 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1045 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic22 _ _ _ Shared00.fact835 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1046 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic22 _ _ _ Shared00.fact828 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1047 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic25 _ _ _ Shared02.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1048 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic22 _ _ _ fact995 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic22 _ _ _ fact998 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1050 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic22 _ _ _ fact1001 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1051 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic23 _ _ _ Shared03.fact69 fact1004 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1052 : CompactSpace (sp44) :=
  propLogic34 _ _ _ Shared02.fact294 Shared02.fact475 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1053 : CompactSpace (sp15) :=
  propLogic23 _ _ _ Shared03.fact54 fact1052 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1054 : LocallyCompactSpace (sp15) :=
  propLogic23 _ _ _ Shared03.fact68 fact1009 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1055 : PrespectralSpace (sp15) :=
  propLogic23 _ _ _ Shared03.fact607 fact1012 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1056 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic22 _ _ _ Shared00.fact815 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h2315 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition994
  have _h2316 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact501 («conditional_rule.product-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1058 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic22 _ _ _ fact1057 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1059 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic25 _ _ _ Shared02.fact698 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1060 : ¬(Finite (sp15)) :=
  propLogic25 _ _ _ Shared02.fact82 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1061 : ¬(Countable (sp15)) :=
  propLogic22 _ _ _ fact1021 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1062 : FirstCountableTopology (sp15) :=
  propLogic23 _ _ _ Shared03.fact615 Shared00.fact820 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1063 : SecondCountableTopology (sp15) :=
  propLogic23 _ _ _ Shared03.fact614 Shared00.fact824 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1064 : BaireSpace (sp15) :=
  propLogic23 _ _ _ Shared01.fact412 Shared00.fact814 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1065 : T0Space (sp15) :=
  propLogic23 _ _ _ Shared03.fact129 Shared00.fact831 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp44)))
private theorem fact1066 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2334 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition994
  have _h2335 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact456 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1067 : ¬(Finite (sp44)) :=
  have _h2338 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition994
  have _h2339 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic22 _ _ _ Shared02.fact491 («conditional_rule.product-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1068 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic22 _ _ _ Shared03.fact124 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1069 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic22 _ _ _ fact1068 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1070 : ¬(T1Space (sp18)) :=
  propLogic25 _ _ _ Shared02.fact309 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1071 : ¬(T1Space (sp5)) :=
  propLogic22 _ _ _ fact1070 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1072 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic25 _ _ _ Shared02.fact302 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1073 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic22 _ _ _ fact1072 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1074 : ¬(T2Space (sp18)) :=
  propLogic25 _ _ _ Shared02.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1075 : ¬(T2Space (sp5)) :=
  propLogic22 _ _ _ fact1074 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1076 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic25 _ _ _ Shared02.fact299 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1077 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic22 _ _ _ fact1076 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1078 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic25 _ _ _ Shared02.fact306 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1079 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic22 _ _ _ fact1078 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1080 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic25 _ _ _ Shared02.fact307 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1081 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic22 _ _ _ fact1080 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1082 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic25 _ _ _ Shared00.fact297 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1083 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic25 _ _ _ Shared00.fact318 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1084 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic25 _ _ _ Shared00.fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1085 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic25 _ _ _ Shared00.fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1086 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic25 _ _ _ Shared00.fact311 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1087 : ¬(CompactSpace (sp5)) :=
  propLogic25 _ _ _ Shared00.fact308 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1088 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic25 _ _ _ Shared00.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1089 : ¬(PrespectralSpace (sp5)) :=
  propLogic25 _ _ _ Shared00.fact309 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1090 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic22 _ _ _ Shared03.fact49 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1091 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic22 _ _ _ fact1090 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1092 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic25 _ _ _ Shared00.fact316 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1093 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic25 _ _ _ Shared02.fact312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1094 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic22 _ _ _ fact1093 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1095 : ¬(Finite (sp5)) :=
  propLogic25 _ _ _ Shared00.fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1096 : Countable (sp18) :=
  propLogic23 _ _ _ Shared02.fact298 Shared03.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1097 : Countable (sp5) :=
  propLogic23 _ _ _ Shared00.fact312 fact1096 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1098 : FirstCountableTopology (sp18) :=
  propLogic23 _ _ _ Shared02.fact301 Shared02.fact682 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1099 : FirstCountableTopology (sp5) :=
  propLogic23 _ _ _ fact952 fact1098 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1100 : SecondCountableTopology (sp18) :=
  propLogic23 _ _ _ Shared02.fact304 Shared02.fact688 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1101 : SecondCountableTopology (sp5) :=
  propLogic23 _ _ _ fact954 fact1100 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1102 : BaireSpace (sp18) :=
  propLogic23 _ _ _ Shared02.fact290 Shared02.fact673 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1103 : BaireSpace (sp5) :=
  propLogic23 _ _ _ Shared00.fact302 fact1102 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1104 : T0Space (sp18) :=
  propLogic23 _ _ _ Shared02.fact305 Shared03.fact130 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : T0Space (sp5) :=
  propLogic23 _ _ _ Shared00.fact319 fact1104 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1106 : TopologyByExample.TDSpace (sp12) :=
  propLogic69 _ _ _ Shared00.fact317 Shared03.fact540 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1107 : ¬(T1Space (sp12)) :=
  propLogic71 _ _ _ Shared03.fact542 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1108 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact532 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1109 : ¬(T2Space (sp12)) :=
  propLogic71 _ _ _ Shared03.fact543 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1110 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact529 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1111 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1112 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact537 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1113 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic70 _ _ _ Shared00.fact297 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1114 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic70 _ _ _ Shared00.fact318 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1115 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic70 _ _ _ Shared00.fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1116 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic70 _ _ _ Shared00.fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1117 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic70 _ _ _ Shared00.fact311 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1118 : ¬(CompactSpace (sp12)) :=
  propLogic70 _ _ _ Shared00.fact308 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1119 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic70 _ _ _ Shared00.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1120 : ¬(PrespectralSpace (sp12)) :=
  propLogic70 _ _ _ Shared00.fact309 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1121 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact520 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1122 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic70 _ _ _ Shared00.fact316 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1123 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic71 _ _ _ Shared03.fact545 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1124 : ¬(Finite (sp12)) :=
  propLogic70 _ _ _ Shared00.fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1125 : Countable (sp12) :=
  propLogic69 _ _ _ Shared00.fact312 Shared03.fact528 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1126 : FirstCountableTopology (sp12) :=
  propLogic69 _ _ _ fact952 Shared03.fact531 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1127 : SecondCountableTopology (sp12) :=
  propLogic69 _ _ _ fact954 Shared03.fact536 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1128 : BaireSpace (sp12) :=
  propLogic69 _ _ _ Shared00.fact302 Shared03.fact517 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1129 : T0Space (sp12) :=
  propLogic69 _ _ _ Shared00.fact319 Shared03.fact541 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1130 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic22 _ _ _ Shared03.fact124 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : ¬(T1Space (sp23)) :=
  propLogic22 _ _ _ Shared02.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1132 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic22 _ _ _ Shared02.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1133 : ¬(T2Space (sp23)) :=
  propLogic22 _ _ _ Shared02.fact695 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1134 : TopologyByExample.DSpace (sp23) :=
  propLogic23 _ _ _ Shared00.fact314 Shared02.fact680 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1135 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic23 _ _ _ Shared00.fact320 Shared02.fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1136 : TopologyByExample.SoberSpace (sp23) :=
  propLogic23 _ _ _ Shared00.fact310 Shared02.fact689 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1137 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic25 _ _ _ Shared00.fact297 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1138 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic25 _ _ _ Shared00.fact318 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1139 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic25 _ _ _ Shared00.fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1140 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic25 _ _ _ Shared00.fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1141 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic25 _ _ _ Shared00.fact311 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1142 : ¬(CompactSpace (sp23)) :=
  propLogic25 _ _ _ Shared00.fact308 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1143 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic25 _ _ _ Shared00.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1144 : ¬(PrespectralSpace (sp23)) :=
  propLogic25 _ _ _ Shared00.fact309 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1145 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic22 _ _ _ Shared03.fact49 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1146 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic25 _ _ _ Shared00.fact316 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1147 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic22 _ _ _ Shared02.fact699 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1148 : ¬(Finite (sp23)) :=
  propLogic25 _ _ _ Shared00.fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1149 : Countable (sp23) :=
  propLogic23 _ _ _ Shared00.fact312 Shared03.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1150 : FirstCountableTopology (sp23) :=
  propLogic23 _ _ _ fact952 Shared02.fact682 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1151 : SecondCountableTopology (sp23) :=
  propLogic23 _ _ _ fact954 Shared02.fact688 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1152 : BaireSpace (sp23) :=
  propLogic23 _ _ _ Shared00.fact302 Shared02.fact673 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1153 : T0Space (sp23) :=
  propLogic23 _ _ _ Shared00.fact319 Shared03.fact130 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1154 : TopologyByExample.TDSpace (sp47) :=
  propLogic6 _ _ _ Shared00.fact317 Shared03.fact539 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1155 : ¬(T1Space (sp47)) :=
  have _h2516 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2517 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic29 _ _ _ Shared02.fact556 («conditional_rule.product-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1156 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h2520 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2521 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic83 _ _ _ Shared00.fact333 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1157 : ¬(T2Space (sp47)) :=
  have _h2524 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2525 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic29 _ _ _ Shared00.fact340 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1158 : TopologyByExample.DSpace (sp47) :=
  propLogic6 _ _ _ Shared00.fact314 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1159 : TopologyByExample.SoberSpace (sp47) :=
  propLogic6 _ _ _ Shared00.fact310 Shared03.fact513 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1160 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic0 _ _ fact1159 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact1161 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h2534 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2535 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared00.fact297 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1162 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h2538 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2539 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic53 _ _ _ _ _ Shared00.fact318 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1163 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h2542 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2543 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared00.fact300 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1164 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h2546 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2547 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared00.fact299 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1165 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  have _h2550 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2551 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared00.fact311 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1166 : ¬(CompactSpace (sp47)) :=
  have _h2554 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2555 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared00.fact308 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1167 : ¬(LocallyCompactSpace (sp47)) :=
  have _h2558 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2559 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic56 _ _ _ Shared00.fact296 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1168 : ¬(PrespectralSpace (sp47)) :=
  have _h2562 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2563 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared00.fact309 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1169 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h2566 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2567 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ _ _ Shared03.fact519 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1170 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h2570 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2571 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared00.fact316 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1171 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2574 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2575 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic29 _ _ _ Shared00.fact343 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1172 : ¬(Finite (sp47)) :=
  have _h2578 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2579 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic21 _ _ _ Shared00.fact315 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1173 : Countable (sp47) :=
  propLogic6 _ _ _ Shared00.fact312 Shared03.fact527 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1174 : FirstCountableTopology (sp47) :=
  propLogic6 _ _ _ fact952 Shared03.fact530 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1175 : SecondCountableTopology (sp47) :=
  propLogic6 _ _ _ fact954 Shared03.fact535 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1176 : BaireSpace (sp47) :=
  have _h2588 : Nonempty TopologyByExample.MetricFan := condition933
  have _h2589 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic57 _ _ _ _ _ _ _ Shared00.fact302 Shared03.fact510 Shared03.fact514 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1177 : T0Space (sp47) :=
  propLogic6 _ _ _ Shared00.fact319 Shared03.fact538 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1178 : TopologyByExample.TDSpace (sp57) :=
  propLogic68 _ _ _ Shared00.fact317 Shared03.fact757 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1179 : T1Space (sp57) :=
  propLogic68 _ _ _ Shared00.fact313 Shared03.fact745 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1180 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic29 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1181 : ¬(T2Space (sp57)) :=
  propLogic29 _ _ _ Shared01.fact812 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1182 : TopologyByExample.DSpace (sp57) :=
  propLogic68 _ _ _ Shared00.fact314 Shared03.fact746 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1183 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic68 _ _ _ Shared00.fact320 Shared00.fact1135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1184 : TopologyByExample.SoberSpace (sp57) :=
  propLogic68 _ _ _ Shared00.fact310 Shared02.fact834 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1185 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic21 _ _ _ Shared00.fact297 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1186 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic21 _ _ _ Shared00.fact318 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1187 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic21 _ _ _ Shared00.fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1188 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic21 _ _ _ Shared00.fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1189 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic21 _ _ _ Shared00.fact311 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1190 : ¬(CompactSpace (sp57)) :=
  propLogic21 _ _ _ Shared00.fact308 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1191 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic21 _ _ _ Shared00.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1192 : ¬(PrespectralSpace (sp57)) :=
  propLogic21 _ _ _ Shared00.fact309 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1193 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic29 _ _ _ Shared03.fact732 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1194 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic21 _ _ _ Shared00.fact316 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1195 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic29 _ _ _ Shared01.fact816 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1196 : ¬(Finite (sp57)) :=
  propLogic21 _ _ _ Shared00.fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1197 : Countable (sp57) :=
  propLogic68 _ _ _ Shared00.fact312 Shared03.fact743 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1198 : FirstCountableTopology (sp57) :=
  propLogic68 _ _ _ fact952 Shared03.fact780 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1199 : SecondCountableTopology (sp57) :=
  propLogic68 _ _ _ fact954 Shared03.fact741 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1200 : BaireSpace (sp57) :=
  propLogic68 _ _ _ Shared00.fact302 Shared02.fact813 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1201 : T0Space (sp57) :=
  propLogic68 _ _ _ Shared00.fact319 Shared03.fact759 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1202 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic13 _ _ fact1069 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1203 : Nonempty (sp5) := by
  have h2645 : Nonempty TopologyByExample.MetricFan := condition933
  let : Nonempty TopologyByExample.MetricFan := h2645
  have h2644 : Nonempty (sp5) := inferInstance
  exact h2644
private theorem fact1204 : ¬(T1Space (sp0)) :=
  have _h2646 : Nonempty (sp5) := condition1203
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact1205 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2649 : Nonempty (sp5) := condition1203
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact1206 : ¬(T2Space (sp0)) :=
  have _h2652 : Nonempty (sp5) := condition1203
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact1207 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic13 _ _ fact1077 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact1208 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic13 _ _ fact1079 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact1209 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic13 _ _ fact1081 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact1210 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic13 _ _ fact1082 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact1211 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic13 _ _ fact1083 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact1212 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic13 _ _ fact1084 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact1213 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic13 _ _ fact1085 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact1214 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic13 _ _ fact1086 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact1215 : CompactSpace (sp0) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact1216 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic13 _ _ fact1088 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact1217 : ¬(PrespectralSpace (sp0)) :=
  propLogic13 _ _ fact1089 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact1218 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic13 _ _ fact1091 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact1219 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic13 _ _ fact1092 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact1220 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2681 : Nonempty (sp5) := condition1203
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1221 : ¬(Finite (sp0)) :=
  propLogic13 _ _ fact1095 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact1222 : Countable (sp0) :=
  propLogic15 _ _ fact1097 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact1223 : FirstCountableTopology (sp0) :=
  propLogic15 _ _ fact1099 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact1224 : SecondCountableTopology (sp0) :=
  propLogic15 _ _ fact1101 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact1225 : BaireSpace (sp0) :=
  propLogic15 _ _ fact1103 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact1226 : T0Space (sp0) :=
  propLogic15 _ _ fact1105 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact1227 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (sp47)) :=
  propLogic15 _ _ fact1154 («conditional_rule.open-extension-t-d» (X := (sp47)))
private theorem fact1228 : TopologyByExample.TDSpace (sp4) :=
  propLogic68 _ _ _ Shared02.fact308 fact1227 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1229 : ¬(T1Space (sp4)) :=
  propLogic21 _ _ _ Shared02.fact309 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1230 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic21 _ _ _ Shared02.fact302 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1231 : ¬(T2Space (sp4)) :=
  propLogic21 _ _ _ Shared02.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1232 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic21 _ _ _ Shared02.fact299 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1233 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic21 _ _ _ Shared02.fact306 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1234 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic21 _ _ _ Shared02.fact307 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1235 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (sp47))) :=
  propLogic13 _ _ fact1161 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact1236 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic29 _ _ _ fact1235 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1237 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (sp47))) :=
  propLogic13 _ _ fact1162 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact1238 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic29 _ _ _ fact1237 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1239 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (sp47))) :=
  propLogic13 _ _ fact1163 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact1240 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic29 _ _ _ fact1239 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1241 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (sp47))) :=
  propLogic13 _ _ fact1164 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact1242 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic29 _ _ _ fact1241 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1243 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (sp47))) :=
  propLogic13 _ _ fact1165 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact1244 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic29 _ _ _ fact1243 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1245 : CompactSpace (TopologyByExample.OpenExtension (sp47)) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact1246 : CompactSpace (sp4) :=
  propLogic68 _ _ _ Shared02.fact294 fact1245 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1247 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (sp47))) :=
  propLogic13 _ _ fact1167 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact1248 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic29 _ _ _ fact1247 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1249 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (sp47))) :=
  propLogic13 _ _ fact1168 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact1250 : ¬(PrespectralSpace (sp4)) :=
  propLogic29 _ _ _ fact1249 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1251 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (sp47))) :=
  propLogic13 _ _ fact1169 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact1252 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic29 _ _ _ fact1251 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1253 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (sp47))) :=
  propLogic13 _ _ fact1170 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact1254 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic29 _ _ _ fact1253 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1255 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic21 _ _ _ Shared02.fact312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1256 : ¬(Finite (sp4)) :=
  propLogic21 _ _ _ Shared02.fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1257 : Countable (TopologyByExample.OpenExtension (sp47)) :=
  propLogic15 _ _ fact1173 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact1258 : Countable (sp4) :=
  propLogic68 _ _ _ Shared02.fact298 fact1257 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1259 : FirstCountableTopology (TopologyByExample.OpenExtension (sp47)) :=
  propLogic15 _ _ fact1174 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact1260 : FirstCountableTopology (sp4) :=
  propLogic68 _ _ _ Shared02.fact301 fact1259 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1261 : SecondCountableTopology (TopologyByExample.OpenExtension (sp47)) :=
  propLogic15 _ _ fact1175 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact1262 : SecondCountableTopology (sp4) :=
  propLogic68 _ _ _ Shared02.fact304 fact1261 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1263 : BaireSpace (TopologyByExample.OpenExtension (sp47)) :=
  propLogic15 _ _ fact1176 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact1264 : BaireSpace (sp4) :=
  propLogic68 _ _ _ Shared02.fact290 fact1263 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1265 : T0Space (TopologyByExample.OpenExtension (sp47)) :=
  propLogic15 _ _ fact1177 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact1266 : T0Space (sp4) :=
  propLogic68 _ _ _ Shared02.fact305 fact1265 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp47))))
private theorem fact1267 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic13 _ _ fact1130 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1268 : Nonempty (sp23) := by
  have h2779 : Nonempty TopologyByExample.MetricFan := condition933
  let : Nonempty TopologyByExample.MetricFan := h2779
  have h2778 : Nonempty (sp23) := inferInstance
  exact h2778
private theorem fact1269 : ¬(T1Space (sp10)) :=
  have _h2780 : Nonempty (sp23) := condition1268
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact1270 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2783 : Nonempty (sp23) := condition1268
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact1271 : ¬(T2Space (sp10)) :=
  have _h2786 : Nonempty (sp23) := condition1268
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact1272 : TopologyByExample.DSpace (sp10) :=
  propLogic15 _ _ fact1134 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact1273 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic15 _ _ fact1135 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact1274 : TopologyByExample.SoberSpace (sp10) :=
  propLogic15 _ _ fact1136 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact1275 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic13 _ _ fact1137 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact1276 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic13 _ _ fact1138 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact1277 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic13 _ _ fact1139 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact1278 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic13 _ _ fact1140 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact1279 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic13 _ _ fact1141 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact1280 : CompactSpace (sp10) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact1281 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic13 _ _ fact1143 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact1282 : ¬(PrespectralSpace (sp10)) :=
  propLogic13 _ _ fact1144 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact1283 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic13 _ _ fact1145 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact1284 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic13 _ _ fact1146 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact1285 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2815 : Nonempty (sp23) := condition1268
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1286 : ¬(Finite (sp10)) :=
  propLogic13 _ _ fact1148 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact1287 : Countable (sp10) :=
  propLogic15 _ _ fact1149 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact1288 : FirstCountableTopology (sp10) :=
  propLogic15 _ _ fact1150 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact1289 : SecondCountableTopology (sp10) :=
  propLogic15 _ _ fact1151 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact1290 : BaireSpace (sp10) :=
  propLogic15 _ _ fact1152 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact1291 : T0Space (sp10) :=
  propLogic15 _ _ fact1153 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact1292 : TopologyByExample.TDSpace (sp27) :=
  propLogic15 _ _ fact1178 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1293 : Nonempty (sp57) := by
  have h2833 : Nonempty TopologyByExample.MetricFan := condition933
  let : Nonempty TopologyByExample.MetricFan := h2833
  have h2832 : Nonempty (sp57) := inferInstance
  exact h2832
private theorem fact1294 : ¬(T1Space (sp27)) :=
  have _h2834 : Nonempty (sp57) := condition1293
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2837 : Nonempty (sp57) := condition1293
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1296 : ¬(T2Space (sp27)) :=
  have _h2840 : Nonempty (sp57) := condition1293
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1297 : TopologyByExample.DSpace (sp27) :=
  propLogic15 _ _ fact1182 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1298 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic15 _ _ fact1183 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1299 : TopologyByExample.SoberSpace (sp27) :=
  propLogic15 _ _ fact1184 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic13 _ _ fact1185 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic13 _ _ fact1186 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic13 _ _ fact1187 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic13 _ _ fact1188 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1304 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic13 _ _ fact1189 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1305 : CompactSpace (sp27) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1306 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic13 _ _ fact1191 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1307 : ¬(PrespectralSpace (sp27)) :=
  propLogic13 _ _ fact1192 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1308 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic13 _ _ fact1193 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1309 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic13 _ _ fact1194 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2869 : Nonempty (sp57) := condition1293
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1311 : ¬(Finite (sp27)) :=
  propLogic13 _ _ fact1196 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1312 : Countable (sp27) :=
  propLogic15 _ _ fact1197 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1313 : FirstCountableTopology (sp27) :=
  propLogic15 _ _ fact1198 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1314 : SecondCountableTopology (sp27) :=
  propLogic15 _ _ fact1199 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1315 : BaireSpace (sp27) :=
  propLogic15 _ _ fact1200 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1316 : T0Space (sp27) :=
  propLogic15 _ _ fact1201 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1317 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic25 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1318 : ¬(T1Space (sp2)) :=
  propLogic25 _ _ _ Shared03.fact625 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic25 _ _ _ Shared02.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1320 : ¬(T2Space (sp2)) :=
  propLogic25 _ _ _ Shared02.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1321 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic22 _ _ _ Shared01.fact1027 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1322 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic22 _ _ _ Shared01.fact1052 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1323 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic22 _ _ _ Shared01.fact1047 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic25 _ _ _ Shared02.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1325 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic23 _ _ _ Shared01.fact418 Shared01.fact1042 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1326 : TopologyByExample.BSpace (sp14) :=
  propLogic69 _ _ _ Shared02.fact289 Shared00.fact755 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1327 : TopologyByExample.BSpace (sp2) :=
  propLogic23 _ _ _ Shared03.fact66 fact1326 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1328 : TopologyByExample.CSpace (sp14) :=
  propLogic69 _ _ _ Shared02.fact291 Shared01.fact1038 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1329 : TopologyByExample.CSpace (sp2) :=
  propLogic23 _ _ _ Shared03.fact67 fact1328 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1330 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic23 _ _ _ Shared03.fact69 Shared01.fact1022 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1331 : ¬(CompactSpace (sp2)) :=
  propLogic22 _ _ _ Shared01.fact1017 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1332 : LocallyCompactSpace (sp2) :=
  propLogic23 _ _ _ Shared03.fact68 Shared01.fact1035 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1333 : PrespectralSpace (sp2) :=
  propLogic23 _ _ _ Shared03.fact607 Shared01.fact1020 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1334 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic22 _ _ _ Shared01.fact1015 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1335 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic22 _ _ _ Shared01.fact1037 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1336 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic25 _ _ _ Shared02.fact698 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1337 : ¬(Finite (sp2)) :=
  propLogic25 _ _ _ Shared02.fact82 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1338 : Countable (sp2) :=
  propLogic23 _ _ _ Shared03.fact81 Shared01.fact1026 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1339 : FirstCountableTopology (sp2) :=
  propLogic23 _ _ _ Shared03.fact615 Shared01.fact1032 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1340 : SecondCountableTopology (sp2) :=
  propLogic23 _ _ _ Shared03.fact614 Shared01.fact1046 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1341 : BaireSpace (sp2) :=
  propLogic23 _ _ _ Shared01.fact412 Shared01.fact1013 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1342 : T0Space (sp2) :=
  propLogic23 _ _ _ Shared03.fact129 Shared01.fact1049 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1343 : TopologyByExample.TDSpace (sp14) :=
  propLogic69 _ _ _ Shared02.fact308 Shared00.fact796 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1344 : AlexandrovDiscrete (sp14) :=
  propLogic69 _ _ _ Shared02.fact288 Shared00.fact753 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1345 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic22 _ _ _ Shared02.fact671 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1346 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic23 _ _ _ Shared02.fact303 Shared02.fact687 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1347 : TopologyByExample.BSpace (sp18) :=
  propLogic23 _ _ _ Shared02.fact289 Shared02.fact672 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1348 : TopologyByExample.CSpace (sp18) :=
  propLogic23 _ _ _ Shared02.fact291 Shared02.fact674 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1349 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic23 _ _ _ Shared02.fact297 Shared03.fact70 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1350 : CompactSpace (sp18) :=
  propLogic23 _ _ _ Shared02.fact294 Shared03.fact55 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1351 : LocallyCompactSpace (sp18) :=
  propLogic23 _ _ _ Shared02.fact296 Shared03.fact102 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1352 : PrespectralSpace (sp18) :=
  propLogic23 _ _ _ Shared02.fact295 Shared02.fact677 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic22 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1354 : ¬(Finite (sp18)) :=
  propLogic25 _ _ _ Shared02.fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1355 : TopologyByExample.TDSpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact716 Shared02.fact308 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1356 : ¬(T1Space (sp51)) :=
  propLogic22 _ _ _ Shared02.fact309 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1357 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic22 _ _ _ Shared02.fact302 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1358 : ¬(T2Space (sp51)) :=
  propLogic22 _ _ _ Shared02.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1359 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic22 _ _ _ Shared02.fact299 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1360 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic22 _ _ _ Shared02.fact306 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1361 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic22 _ _ _ Shared02.fact307 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1362 : AlexandrovDiscrete (sp51) :=
  propLogic23 _ _ _ Shared03.fact63 Shared02.fact288 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1363 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact1036 Shared02.fact303 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1364 : TopologyByExample.BSpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact701 Shared02.fact289 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1365 : TopologyByExample.CSpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact1035 Shared02.fact291 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1366 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact65 Shared02.fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1367 : CompactSpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact52 Shared02.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1368 : LocallyCompactSpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact64 Shared02.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1369 : PrespectralSpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact702 Shared02.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1370 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact46 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1371 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact106 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1372 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic22 _ _ _ Shared02.fact312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1373 : ¬(Finite (sp51)) :=
  propLogic22 _ _ _ Shared02.fact300 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1374 : Countable (sp51) :=
  propLogic23 _ _ _ Shared03.fact80 Shared02.fact298 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1375 : FirstCountableTopology (sp51) :=
  propLogic23 _ _ _ Shared02.fact380 Shared02.fact301 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1376 : SecondCountableTopology (sp51) :=
  propLogic23 _ _ _ Shared02.fact388 Shared02.fact304 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1377 : BaireSpace (sp51) :=
  propLogic23 _ _ _ Shared02.fact369 Shared02.fact290 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1378 : T0Space (sp51) :=
  propLogic23 _ _ _ Shared03.fact128 Shared02.fact305 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1379 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic21 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1380 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic22 _ _ _ fact1379 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1381 : ¬(T1Space (sp48)) :=
  propLogic21 _ _ _ Shared03.fact625 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1382 : ¬(T1Space (sp19)) :=
  propLogic22 _ _ _ fact1381 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1383 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic21 _ _ _ Shared02.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1384 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic22 _ _ _ fact1383 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1385 : ¬(T2Space (sp48)) :=
  propLogic21 _ _ _ Shared02.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1386 : ¬(T2Space (sp19)) :=
  propLogic22 _ _ _ fact1385 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1387 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic29 _ _ _ Shared02.fact299 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1388 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic22 _ _ _ fact1387 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1389 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic29 _ _ _ Shared02.fact306 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1390 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic22 _ _ _ fact1389 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1391 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic29 _ _ _ Shared02.fact307 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1392 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic22 _ _ _ fact1391 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1393 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic25 _ _ _ Shared00.fact297 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1394 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic25 _ _ _ Shared00.fact318 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1395 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic25 _ _ _ Shared00.fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1396 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic25 _ _ _ Shared00.fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1397 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic25 _ _ _ Shared00.fact311 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1398 : ¬(CompactSpace (sp19)) :=
  propLogic25 _ _ _ Shared00.fact308 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1399 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic25 _ _ _ Shared00.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1400 : ¬(PrespectralSpace (sp19)) :=
  propLogic25 _ _ _ Shared00.fact309 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1401 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic68 _ _ _ Shared01.fact155 Shared02.fact293 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1402 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic23 _ _ _ Shared00.fact306 fact1401 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1403 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic25 _ _ _ Shared00.fact316 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1404 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic21 _ _ _ Shared02.fact698 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic22 _ _ _ fact1404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1406 : ¬(Finite (sp19)) :=
  propLogic25 _ _ _ Shared00.fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1407 : Countable (sp48) :=
  propLogic68 _ _ _ Shared03.fact81 Shared02.fact298 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1408 : Countable (sp19) :=
  propLogic23 _ _ _ Shared00.fact312 fact1407 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1409 : FirstCountableTopology (sp48) :=
  propLogic68 _ _ _ Shared03.fact615 Shared02.fact301 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1410 : FirstCountableTopology (sp19) :=
  propLogic23 _ _ _ fact952 fact1409 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1411 : SecondCountableTopology (sp48) :=
  propLogic68 _ _ _ Shared03.fact614 Shared02.fact304 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1412 : SecondCountableTopology (sp19) :=
  propLogic23 _ _ _ fact954 fact1411 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1413 : BaireSpace (sp48) :=
  propLogic68 _ _ _ Shared01.fact412 Shared02.fact290 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1414 : BaireSpace (sp19) :=
  propLogic23 _ _ _ Shared00.fact302 fact1413 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1415 : T0Space (sp48) :=
  propLogic68 _ _ _ Shared03.fact129 Shared02.fact305 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1416 : T0Space (sp19) :=
  propLogic23 _ _ _ Shared00.fact319 fact1415 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp48)))
private theorem fact1417 : TopologyByExample.TDSpace (sp53) :=
  propLogic68 _ _ _ Shared00.fact317 Shared02.fact308 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1418 : ¬(T1Space (sp53)) :=
  propLogic29 _ _ _ Shared02.fact309 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1419 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic29 _ _ _ Shared02.fact302 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1420 : ¬(T2Space (sp53)) :=
  propLogic29 _ _ _ Shared02.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1421 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic29 _ _ _ Shared02.fact299 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1422 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic29 _ _ _ Shared02.fact306 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1423 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic29 _ _ _ Shared02.fact307 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1424 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic21 _ _ _ Shared00.fact297 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1425 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic21 _ _ _ Shared00.fact318 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1426 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic21 _ _ _ Shared00.fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1427 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic21 _ _ _ Shared00.fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1428 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic21 _ _ _ Shared00.fact311 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1429 : ¬(CompactSpace (sp53)) :=
  propLogic21 _ _ _ Shared00.fact308 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1430 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic21 _ _ _ Shared00.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1431 : ¬(PrespectralSpace (sp53)) :=
  propLogic21 _ _ _ Shared00.fact309 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1432 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic68 _ _ _ Shared00.fact306 Shared02.fact293 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1433 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic21 _ _ _ Shared00.fact316 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic29 _ _ _ Shared02.fact312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1435 : ¬(Finite (sp53)) :=
  propLogic21 _ _ _ Shared00.fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1436 : Countable (sp53) :=
  propLogic68 _ _ _ Shared00.fact312 Shared02.fact298 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1437 : FirstCountableTopology (sp53) :=
  propLogic68 _ _ _ fact952 Shared02.fact301 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1438 : SecondCountableTopology (sp53) :=
  propLogic68 _ _ _ fact954 Shared02.fact304 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1439 : BaireSpace (sp53) :=
  propLogic68 _ _ _ Shared00.fact302 Shared02.fact290 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1440 : T0Space (sp53) :=
  propLogic68 _ _ _ Shared00.fact319 Shared02.fact305 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1441 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic29 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1442 : ¬(T1Space (sp56)) :=
  propLogic29 _ _ _ Shared03.fact625 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1443 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic29 _ _ _ Shared02.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1444 : ¬(T2Space (sp56)) :=
  propLogic29 _ _ _ Shared02.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1445 : TopologyByExample.DSpace (sp56) :=
  propLogic68 _ _ _ Shared00.fact314 Shared03.fact611 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1446 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic68 _ _ _ Shared00.fact320 Shared02.fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1447 : TopologyByExample.SoberSpace (sp56) :=
  propLogic68 _ _ _ Shared00.fact310 Shared02.fact426 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1448 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic21 _ _ _ Shared00.fact297 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1449 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic21 _ _ _ Shared00.fact318 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1450 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic21 _ _ _ Shared00.fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1451 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic21 _ _ _ Shared00.fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1452 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic21 _ _ _ Shared00.fact311 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1453 : ¬(CompactSpace (sp56)) :=
  propLogic21 _ _ _ Shared00.fact308 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1454 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic21 _ _ _ Shared00.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1455 : ¬(PrespectralSpace (sp56)) :=
  propLogic21 _ _ _ Shared00.fact309 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1456 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic68 _ _ _ Shared00.fact306 Shared01.fact155 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1457 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic21 _ _ _ Shared00.fact316 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1458 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic29 _ _ _ Shared02.fact698 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1459 : ¬(Finite (sp56)) :=
  propLogic21 _ _ _ Shared00.fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1460 : Countable (sp56) :=
  propLogic68 _ _ _ Shared00.fact312 Shared03.fact81 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1461 : FirstCountableTopology (sp56) :=
  propLogic68 _ _ _ fact952 Shared03.fact615 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1462 : SecondCountableTopology (sp56) :=
  propLogic68 _ _ _ fact954 Shared03.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1463 : BaireSpace (sp56) :=
  propLogic68 _ _ _ Shared00.fact302 Shared01.fact412 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1464 : T0Space (sp56) :=
  propLogic68 _ _ _ Shared00.fact319 Shared03.fact129 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1465 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic13 _ _ fact1380 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1466 : Nonempty (sp19) := by
  have h3183 : Nonempty TopologyByExample.MetricFan := condition933
  let : Nonempty TopologyByExample.MetricFan := h3183
  have h3182 : Nonempty (sp19) := inferInstance
  exact h3182
private theorem fact1467 : ¬(T1Space (sp8)) :=
  have _h3184 : Nonempty (sp19) := condition1466
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact1468 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h3187 : Nonempty (sp19) := condition1466
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact1469 : ¬(T2Space (sp8)) :=
  have _h3190 : Nonempty (sp19) := condition1466
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact1470 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic13 _ _ fact1388 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact1471 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic13 _ _ fact1390 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact1472 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic13 _ _ fact1392 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact1473 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic13 _ _ fact1393 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact1474 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic13 _ _ fact1394 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact1475 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic13 _ _ fact1395 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact1476 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic13 _ _ fact1396 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact1477 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic13 _ _ fact1397 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact1478 : CompactSpace (sp8) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact1479 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic13 _ _ fact1399 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact1480 : ¬(PrespectralSpace (sp8)) :=
  propLogic13 _ _ fact1400 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact1481 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic15 _ _ fact1402 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact1482 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic13 _ _ fact1403 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact1483 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h3219 : Nonempty (sp19) := condition1466
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1484 : ¬(Finite (sp8)) :=
  propLogic13 _ _ fact1406 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact1485 : Countable (sp8) :=
  propLogic15 _ _ fact1408 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact1486 : FirstCountableTopology (sp8) :=
  propLogic15 _ _ fact1410 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact1487 : SecondCountableTopology (sp8) :=
  propLogic15 _ _ fact1412 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact1488 : BaireSpace (sp8) :=
  propLogic15 _ _ fact1414 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact1489 : T0Space (sp8) :=
  propLogic15 _ _ fact1416 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact1490 : TopologyByExample.TDSpace (sp24) :=
  propLogic15 _ _ fact1417 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1491 : Nonempty (sp53) := by
  have h3237 : Nonempty TopologyByExample.MetricFan := condition933
  let : Nonempty TopologyByExample.MetricFan := h3237
  have h3236 : Nonempty (sp53) := inferInstance
  exact h3236
private theorem fact1492 : ¬(T1Space (sp24)) :=
  have _h3238 : Nonempty (sp53) := condition1491
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1493 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3241 : Nonempty (sp53) := condition1491
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1494 : ¬(T2Space (sp24)) :=
  have _h3244 : Nonempty (sp53) := condition1491
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1495 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic13 _ _ fact1421 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1496 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic13 _ _ fact1422 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1497 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic13 _ _ fact1423 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1498 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic13 _ _ fact1424 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1499 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic13 _ _ fact1425 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1500 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic13 _ _ fact1426 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1501 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic13 _ _ fact1427 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1502 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic13 _ _ fact1428 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1503 : CompactSpace (sp24) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1504 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic13 _ _ fact1430 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1505 : ¬(PrespectralSpace (sp24)) :=
  propLogic13 _ _ fact1431 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1506 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic15 _ _ fact1432 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1507 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic13 _ _ fact1433 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1508 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3273 : Nonempty (sp53) := condition1491
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1509 : ¬(Finite (sp24)) :=
  propLogic13 _ _ fact1435 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1510 : Countable (sp24) :=
  propLogic15 _ _ fact1436 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1511 : FirstCountableTopology (sp24) :=
  propLogic15 _ _ fact1437 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1512 : SecondCountableTopology (sp24) :=
  propLogic15 _ _ fact1438 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1513 : BaireSpace (sp24) :=
  propLogic15 _ _ fact1439 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1514 : T0Space (sp24) :=
  propLogic15 _ _ fact1440 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1515 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic13 _ _ fact1441 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1516 : Nonempty (sp56) := by
  have h3291 : Nonempty TopologyByExample.MetricFan := condition933
  let : Nonempty TopologyByExample.MetricFan := h3291
  have h3290 : Nonempty (sp56) := inferInstance
  exact h3290
private theorem fact1517 : ¬(T1Space (sp26)) :=
  have _h3292 : Nonempty (sp56) := condition1516
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact1518 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h3295 : Nonempty (sp56) := condition1516
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact1519 : ¬(T2Space (sp26)) :=
  have _h3298 : Nonempty (sp56) := condition1516
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact1520 : TopologyByExample.DSpace (sp26) :=
  propLogic15 _ _ fact1445 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact1521 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic15 _ _ fact1446 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact1522 : TopologyByExample.SoberSpace (sp26) :=
  propLogic15 _ _ fact1447 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact1523 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic13 _ _ fact1448 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact1524 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic13 _ _ fact1449 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact1525 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic13 _ _ fact1450 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact1526 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic13 _ _ fact1451 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact1527 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic13 _ _ fact1452 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact1528 : CompactSpace (sp26) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact1529 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic13 _ _ fact1454 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact1530 : ¬(PrespectralSpace (sp26)) :=
  propLogic13 _ _ fact1455 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact1531 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic15 _ _ fact1456 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact1532 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic13 _ _ fact1457 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact1533 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h3327 : Nonempty (sp56) := condition1516
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1534 : ¬(Finite (sp26)) :=
  propLogic13 _ _ fact1459 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact1535 : Countable (sp26) :=
  propLogic15 _ _ fact1460 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact1536 : FirstCountableTopology (sp26) :=
  propLogic15 _ _ fact1461 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact1537 : SecondCountableTopology (sp26) :=
  propLogic15 _ _ fact1462 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact1538 : BaireSpace (sp26) :=
  propLogic15 _ _ fact1463 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact1539 : T0Space (sp26) :=
  propLogic15 _ _ fact1464 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact1540 : TopologyByExample.TDSpace (sp62) :=
  propLogic15 _ _ Shared00.fact317 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MetricFan)))
private theorem fact1541 : ¬(T1Space (sp62)) :=
  have _h3344 : Nonempty TopologyByExample.MetricFan := condition933
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3347 : Nonempty TopologyByExample.MetricFan := condition933
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1543 : ¬(T2Space (sp62)) :=
  have _h3350 : Nonempty TopologyByExample.MetricFan := condition933
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact1544 : TopologyByExample.DSpace (sp62) :=
  propLogic15 _ _ Shared00.fact314 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1545 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic15 _ _ Shared00.fact320 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MetricFan)))
private theorem fact1546 : TopologyByExample.SoberSpace (sp62) :=
  propLogic15 _ _ Shared00.fact310 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MetricFan)))
private theorem fact1547 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic13 _ _ Shared00.fact297 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MetricFan)))
private theorem fact1548 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic13 _ _ Shared00.fact318 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MetricFan)))
private theorem fact1549 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic13 _ _ Shared00.fact300 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1550 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic13 _ _ Shared00.fact299 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1551 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic13 _ _ Shared00.fact311 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1552 : CompactSpace (sp62) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1553 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic13 _ _ Shared00.fact296 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1554 : ¬(PrespectralSpace (sp62)) :=
  propLogic13 _ _ Shared00.fact309 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MetricFan)))
private theorem fact1555 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic15 _ _ Shared00.fact306 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MetricFan)))
private theorem fact1556 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic13 _ _ Shared00.fact316 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MetricFan)))
private theorem fact1557 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3379 : Nonempty TopologyByExample.MetricFan := condition933
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1558 : ¬(Finite (sp62)) :=
  propLogic13 _ _ Shared00.fact315 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MetricFan)))
private theorem fact1559 : Countable (sp62) :=
  propLogic15 _ _ Shared00.fact312 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1560 : FirstCountableTopology (sp62) :=
  propLogic15 _ _ fact952 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1561 : SecondCountableTopology (sp62) :=
  propLogic15 _ _ fact954 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1562 : BaireSpace (sp62) :=
  propLogic15 _ _ Shared00.fact302 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact1563 : T0Space (sp62) :=
  propLogic15 _ _ Shared00.fact319 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact1564 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic70 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1565 : ¬(T1Space (sp17)) :=
  propLogic70 _ _ _ Shared03.fact625 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1566 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic70 _ _ _ Shared02.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1567 : ¬(T2Space (sp17)) :=
  propLogic70 _ _ _ Shared02.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1568 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic29 _ _ _ Shared02.fact299 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1569 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic71 _ _ _ fact1568 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1570 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic29 _ _ _ Shared02.fact306 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1571 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic71 _ _ _ fact1570 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1572 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic29 _ _ _ Shared02.fact307 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1573 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic71 _ _ _ fact1572 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1574 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic70 _ _ _ Shared02.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1575 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic68 _ _ _ Shared02.fact242 Shared02.fact303 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1576 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic69 _ _ _ Shared01.fact418 fact1575 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1577 : TopologyByExample.BSpace (sp50) :=
  propLogic68 _ _ _ Shared03.fact1012 Shared02.fact289 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1578 : TopologyByExample.BSpace (sp17) :=
  propLogic69 _ _ _ Shared03.fact66 fact1577 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1579 : TopologyByExample.CSpace (sp50) :=
  propLogic68 _ _ _ Shared02.fact228 Shared02.fact291 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1580 : TopologyByExample.CSpace (sp17) :=
  propLogic69 _ _ _ Shared03.fact67 fact1579 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1581 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic68 _ _ _ Shared03.fact991 Shared02.fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1582 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic69 _ _ _ Shared03.fact69 fact1581 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1583 : ¬(CompactSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact987 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1584 : ¬(CompactSpace (sp17)) :=
  propLogic71 _ _ _ fact1583 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1585 : LocallyCompactSpace (sp50) :=
  propLogic68 _ _ _ Shared03.fact990 Shared02.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1586 : LocallyCompactSpace (sp17) :=
  propLogic69 _ _ _ Shared03.fact68 fact1585 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1587 : PrespectralSpace (sp50) :=
  propLogic68 _ _ _ Shared03.fact1013 Shared02.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1588 : PrespectralSpace (sp17) :=
  propLogic69 _ _ _ Shared03.fact607 fact1587 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1589 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic68 _ _ _ Shared03.fact981 Shared02.fact293 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1590 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic69 _ _ _ Shared01.fact155 fact1589 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1591 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact998 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1592 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic71 _ _ _ fact1591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1593 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic70 _ _ _ Shared02.fact698 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1594 : ¬(Finite (sp17)) :=
  propLogic70 _ _ _ Shared02.fact82 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1595 : Countable (sp50) :=
  propLogic68 _ _ _ Shared03.fact993 Shared02.fact298 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1596 : Countable (sp17) :=
  propLogic69 _ _ _ Shared03.fact81 fact1595 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1597 : FirstCountableTopology (sp50) :=
  propLogic68 _ _ _ Shared03.fact1020 Shared02.fact301 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1598 : FirstCountableTopology (sp17) :=
  propLogic69 _ _ _ Shared03.fact615 fact1597 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1599 : SecondCountableTopology (sp50) :=
  propLogic68 _ _ _ Shared03.fact1025 Shared02.fact304 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1600 : SecondCountableTopology (sp17) :=
  propLogic69 _ _ _ Shared03.fact614 fact1599 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1601 : BaireSpace (sp50) :=
  propLogic68 _ _ _ Shared02.fact226 Shared02.fact290 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1602 : BaireSpace (sp17) :=
  propLogic69 _ _ _ Shared01.fact412 fact1601 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1603 : T0Space (sp50) :=
  propLogic68 _ _ _ Shared03.fact1004 Shared02.fact305 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1604 : T0Space (sp17) :=
  propLogic69 _ _ _ Shared03.fact129 fact1603 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1605 : TopologyByExample.TDSpace (sp50) :=
  propLogic68 _ _ _ Shared03.fact1028 Shared02.fact308 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1606 : ¬(T1Space (sp50)) :=
  propLogic21 _ _ _ Shared02.fact248 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1607 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic21 _ _ _ Shared02.fact238 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1608 : ¬(T2Space (sp50)) :=
  propLogic21 _ _ _ Shared02.fact249 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1609 : AlexandrovDiscrete (sp50) :=
  propLogic68 _ _ _ Shared03.fact989 Shared02.fact288 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic21 _ _ _ Shared02.fact237 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1611 : ¬(Finite (sp50)) :=
  propLogic21 _ _ _ Shared03.fact1018 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1612 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic13 _ _ fact1564 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1613 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3493 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1614 : Nonempty (sp17) := by
  have h3494 : Nonempty TopologyByExample.NatTopScottSpace := condition1613
  let : Nonempty TopologyByExample.NatTopScottSpace := h3494
  have h3492 : Nonempty (sp17) := inferInstance
  exact h3492
private theorem fact1615 : ¬(T1Space (sp6)) :=
  have _h3495 : Nonempty (sp17) := condition1614
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact1616 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h3498 : Nonempty (sp17) := condition1614
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact1617 : ¬(T2Space (sp6)) :=
  have _h3501 : Nonempty (sp17) := condition1614
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact1618 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic13 _ _ fact1569 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact1619 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic13 _ _ fact1571 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact1620 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic13 _ _ fact1573 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact1621 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic13 _ _ fact1574 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact1622 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic15 _ _ fact1576 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact1623 : TopologyByExample.BSpace (sp6) :=
  propLogic15 _ _ fact1578 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact1624 : TopologyByExample.CSpace (sp6) :=
  propLogic15 _ _ fact1580 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact1625 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic15 _ _ fact1582 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact1626 : CompactSpace (sp6) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact1627 : LocallyCompactSpace (sp6) :=
  propLogic15 _ _ fact1586 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact1628 : PrespectralSpace (sp6) :=
  propLogic15 _ _ fact1588 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact1629 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic15 _ _ fact1590 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact1630 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic13 _ _ fact1592 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact1631 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h3530 : Nonempty (sp17) := condition1614
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact1632 : ¬(Finite (sp6)) :=
  propLogic13 _ _ fact1594 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact1633 : Countable (sp6) :=
  propLogic15 _ _ fact1596 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact1634 : FirstCountableTopology (sp6) :=
  propLogic15 _ _ fact1598 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact1635 : SecondCountableTopology (sp6) :=
  propLogic15 _ _ fact1600 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact1636 : BaireSpace (sp6) :=
  propLogic15 _ _ fact1602 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact1637 : T0Space (sp6) :=
  propLogic15 _ _ fact1604 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact1638 : TopologyByExample.TDSpace (sp21) :=
  propLogic15 _ _ fact1605 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1639 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3548 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1640 : Nonempty (sp50) := by
  have h3549 : Nonempty TopologyByExample.KhalimskyLine := condition1639
  let : Nonempty TopologyByExample.KhalimskyLine := h3549
  have h3547 : Nonempty (sp50) := inferInstance
  exact h3547
private theorem fact1641 : ¬(T1Space (sp21)) :=
  have _h3550 : Nonempty (sp50) := condition1640
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact1642 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h3553 : Nonempty (sp50) := condition1640
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact1643 : ¬(T2Space (sp21)) :=
  have _h3556 : Nonempty (sp50) := condition1640
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact1644 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic13 _ _ fact1568 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact1645 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic13 _ _ fact1570 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact1646 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic13 _ _ fact1572 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact1647 : AlexandrovDiscrete (sp21) :=
  propLogic15 _ _ fact1609 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact1648 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic15 _ _ fact1575 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact1649 : TopologyByExample.BSpace (sp21) :=
  propLogic15 _ _ fact1577 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact1650 : TopologyByExample.CSpace (sp21) :=
  propLogic15 _ _ fact1579 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact1651 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic15 _ _ fact1581 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact1652 : CompactSpace (sp21) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact1653 : LocallyCompactSpace (sp21) :=
  propLogic15 _ _ fact1585 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact1654 : PrespectralSpace (sp21) :=
  propLogic15 _ _ fact1587 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact1655 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic15 _ _ fact1589 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact1656 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic13 _ _ fact1591 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact1657 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h3585 : Nonempty (sp50) := condition1640
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1658 : ¬(Finite (sp21)) :=
  propLogic13 _ _ fact1611 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact1659 : Countable (sp21) :=
  propLogic15 _ _ fact1595 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact1660 : FirstCountableTopology (sp21) :=
  propLogic15 _ _ fact1597 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact1661 : SecondCountableTopology (sp21) :=
  propLogic15 _ _ fact1599 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact1662 : BaireSpace (sp21) :=
  propLogic15 _ _ fact1601 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact1663 : T0Space (sp21) :=
  propLogic15 _ _ fact1603 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact1664 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic21 _ _ _ Shared02.fact16 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1665 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic68 _ _ _ Shared01.fact418 Shared02.fact303 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1666 : TopologyByExample.BSpace (sp48) :=
  propLogic68 _ _ _ Shared03.fact66 Shared02.fact289 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1667 : TopologyByExample.CSpace (sp48) :=
  propLogic68 _ _ _ Shared03.fact67 Shared02.fact291 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1668 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic68 _ _ _ Shared03.fact69 Shared02.fact297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1669 : CompactSpace (sp48) :=
  propLogic68 _ _ _ Shared03.fact54 Shared02.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1670 : LocallyCompactSpace (sp48) :=
  propLogic68 _ _ _ Shared03.fact68 Shared02.fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1671 : PrespectralSpace (sp48) :=
  propLogic68 _ _ _ Shared03.fact607 Shared02.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1672 : TopologicalSpace.NoetherianSpace (sp48) :=
  propLogic68 _ _ _ Shared03.fact53 Shared02.fact292 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1673 : ¬(Finite (sp48)) :=
  propLogic21 _ _ _ Shared02.fact82 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1674 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic8 _ _ _ Shared00.fact301 Shared00.fact303 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
-- 00000000000000000000000: sum(misra-e0, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact13, fact16, fact25, fact27, fact33, fact36, fact37, fact38, fact39, fact41, fact42, fact46, fact49, fact52, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (0 : Nat).testBit i.val) :=
  Core.mk_realises 0 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact13) (dec_false fact16) (dec_false fact25) (dec_false fact27) (dec_false fact33) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact41) (dec_false fact42) (dec_false fact46) (dec_false fact49) (dec_false fact52) (dec_false fact54) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (0 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact56, realises0⟩
-- 10000000000000000000000: sum(misra-e0, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1 : Nat).testBit i.val) :=
  Core.mk_realises 1 (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact80, realises1⟩
-- 10001000000000000000000: sum(misra-e0, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact81, fact82, fact83, fact84, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (17 : Nat).testBit i.val) :=
  Core.mk_realises 17 (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact105, realises3⟩
-- 11001000000000000000000: sum(misra-e0, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (19 : Nat).testBit i.val) :=
  Core.mk_realises 19 (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (19 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact129, realises4⟩
-- 10001110000000000000000: product(misra-sparse-limit, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact130, fact133, fact134, fact135, fact136, fact138, fact137, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (113 : Nat).testBit i.val) :=
  Core.mk_realises 113 (dec_true fact130) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_true fact138) (dec_true fact137) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact155, realises9⟩
-- 11001110000000000000000: product(misra-sparse-limit, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact156, fact157, fact159, fact160, fact161, fact163, fact162, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (115 : Nat).testBit i.val) :=
  Core.mk_realises 115 (dec_true fact156) (dec_true fact157) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_true fact163) (dec_true fact162) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (115 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact180, realises10⟩
-- 00000000000010000000000: open-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact181, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4096 : Nat).testBit i.val) :=
  Core.mk_realises 4096 (dec_false fact181) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4096 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact206, realises14⟩
-- 00000000000000010000000: sum(misra-e0, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (32768 : Nat).testBit i.val) :=
  Core.mk_realises 32768 (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact231, realises59⟩
-- 10000000000000010000000: sum(misra-e0, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (32769 : Nat).testBit i.val) :=
  Core.mk_realises 32769 (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact255, realises60⟩
-- 10001000000000010000000: sum(misra-e0, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (32785 : Nat).testBit i.val) :=
  Core.mk_realises 32785 (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32785 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact279, realises62⟩
-- 11001000000000010000000: sum(misra-e0, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) := ⟨fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (32787 : Nat).testBit i.val) :=
  Core.mk_realises 32787 (dec_true fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32787 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)), inferInstance, fact303, realises63⟩
-- 11111110000000010000000: misra-sparse-limit
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (TopologyByExample.TDSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (T1Space TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (T2Space TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.DSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(CompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(PrespectralSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(Finite TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(Countable TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(BaireSpace TopologyByExample.MisraSparse.EnumeratedLimit)) := ⟨Shared03.fact233, Shared03.fact232, Shared03.fact239, Shared03.fact231, Shared03.fact254, Shared03.fact264, Shared03.fact249, Shared03.fact230, Shared03.fact259, Shared03.fact235, Shared03.fact234, Shared03.fact250, Shared03.fact243, Shared03.fact247, Shared03.fact248, Shared03.fact240, Shared03.fact258, Shared03.fact265, Shared03.fact256, Shared03.fact253, Shared03.fact257, Shared03.fact260, Shared03.fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (TopologyByExample.MisraSparse.EnumeratedLimit) = (fun i ↦ (32895 : Nat).testBit i.val) :=
  Core.mk_realises 32895 (dec_true Shared03.fact233) (dec_true Shared03.fact232) (dec_true Shared03.fact239) (dec_true Shared03.fact231) (dec_true Shared03.fact254) (dec_true Shared03.fact264) (dec_true Shared03.fact249) (dec_false Shared03.fact230) (dec_false Shared03.fact259) (dec_false Shared03.fact235) (dec_false Shared03.fact234) (dec_false Shared03.fact250) (dec_false Shared03.fact243) (dec_false Shared03.fact247) (dec_false Shared03.fact248) (dec_true Shared03.fact240) (dec_false Shared03.fact258) (dec_false Shared03.fact265) (dec_false Shared03.fact256) (dec_false Shared03.fact253) (dec_false Shared03.fact257) (dec_false Shared03.fact260) (dec_false Shared03.fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraSparse.EnumeratedLimit), inferInstance, Shared03.fact261, realises72⟩
-- 00000000000010010000000: open-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact304, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (36864 : Nat).testBit i.val) :=
  Core.mk_realises 36864 (dec_false fact304) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact328, realises76⟩
-- 10001000000010010000000: open-extension(sum(misra-e0, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))))) := ⟨fact329, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (36881 : Nat).testBit i.val) :=
  Core.mk_realises 36881 (dec_true fact329) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36881 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))), inferInstance, fact353, realises79⟩
-- 10001110000010010000000: open-extension(misra-sparse-limit)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)))) := ⟨fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)) = (fun i ↦ (36977 : Nat).testBit i.val) :=
  Core.mk_realises 36977 (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_true fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)), inferInstance, fact377, realises84⟩
-- 10000000000101000000100: sum(long-ray, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  Core.mk_realises 1058817 (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact401, realises228⟩
-- 10000001111111111001110: nat-upper-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness497 : (TopologyByExample.TDSpace TopologyByExample.NatUpperSpace) ∧ (¬(T1Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace)) ∧ (¬(T2Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace) ∧ (CompactSpace TopologyByExample.NatUpperSpace) ∧ (LocallyCompactSpace TopologyByExample.NatUpperSpace) ∧ (PrespectralSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace)) ∧ (¬(Finite TopologyByExample.NatUpperSpace)) ∧ (Countable TopologyByExample.NatUpperSpace) ∧ (FirstCountableTopology TopologyByExample.NatUpperSpace) ∧ (SecondCountableTopology TopologyByExample.NatUpperSpace) ∧ (¬(BaireSpace TopologyByExample.NatUpperSpace)) := ⟨Shared03.fact278, Shared03.fact279, Shared03.fact273, Shared03.fact280, Shared03.fact88, Shared03.fact276, Shared03.fact277, Shared03.fact74, Shared03.fact274, Shared03.fact266, Shared03.fact268, Shared03.fact76, Shared03.fact59, Shared03.fact75, Shared03.fact270, Shared03.fact269, Shared03.fact58, Shared03.fact282, Shared03.fact271, Shared03.fact84, Shared03.fact272, Shared03.fact275, Shared03.fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises497 : Core.studyRow (TopologyByExample.NatUpperSpace) = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  Core.mk_realises 3800961 (dec_true Shared03.fact278) (dec_false Shared03.fact279) (dec_false Shared03.fact273) (dec_false Shared03.fact280) (dec_false Shared03.fact88) (dec_false Shared03.fact276) (dec_false Shared03.fact277) (dec_true Shared03.fact74) (dec_true Shared03.fact274) (dec_true Shared03.fact266) (dec_true Shared03.fact268) (dec_true Shared03.fact76) (dec_true Shared03.fact59) (dec_true Shared03.fact75) (dec_true Shared03.fact270) (dec_true Shared03.fact269) (dec_true Shared03.fact58) (dec_false Shared03.fact282) (dec_false Shared03.fact271) (dec_true Shared03.fact84) (dec_true Shared03.fact272) (dec_true Shared03.fact275) (dec_false Shared03.fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow497 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatUpperSpace), inferInstance, Shared03.fact133, realises497⟩
-- 00000000000000000000001: closed-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness499 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises499 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow499 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact425, realises499⟩
-- 10000000000000000000001: sum(misra-e0, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness500 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises500 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  Core.mk_realises 4194305 (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow500 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact450, realises500⟩
-- 10001000000000000000001: sum(misra-e0, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness502 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises502 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  Core.mk_realises 4194321 (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow502 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact474, realises502⟩
-- 11001000000000000000001: sum(misra-e0, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness503 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises503 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  Core.mk_realises 4194323 (dec_true fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow503 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact498, realises503⟩
-- 00001110000000000000001: sum(misra-e0, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness507 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact499, fact500, fact501, fact502, fact503, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises507 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194416 : Nat).testBit i.val) :=
  Core.mk_realises 4194416 (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_true fact503) (dec_true fact505) (dec_true fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_true fact522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow507 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact523, realises507⟩
-- 10001110000000000000001: product(misra-e0, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness508 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact524, fact525, fact526, fact527, fact528, fact530, fact529, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises508 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  Core.mk_realises 4194417 (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_true fact530) (dec_true fact529) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow508 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact547, realises508⟩
-- 11001110000000000000001: product(misra-e0, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness509 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact548, fact549, fact550, fact551, fact552, fact554, fact553, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises509 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  Core.mk_realises 4194419 (dec_true fact548) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_true fact554) (dec_true fact553) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow509 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact571, realises509⟩
-- 00000000000010000000001: closed-extension(open-extension(sum(misra-e0, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness513 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact572, fact574, fact576, fact580, fact573, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact575, fact591, fact598, fact599, fact600, fact596, fact601, fact602⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises513 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  Core.mk_realises 4198400 (dec_false fact572) (dec_false fact574) (dec_false fact576) (dec_false fact580) (dec_false fact573) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact575) (dec_false fact591) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact596) (dec_false fact601) (dec_true fact602)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow513 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact603, realises513⟩
-- 10001110000010000000001: open-extension(product(misra-e0, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness521 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact604, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises521 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  Core.mk_realises 4198513 (dec_true fact604) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_true fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow521 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact628, realises521⟩
-- 00000000000000010000001: closed-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness578 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises578 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  Core.mk_realises 4227072 (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow578 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact652, realises578⟩
-- 10000000000000010000001: sum(misra-e0, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness579 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises579 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  Core.mk_realises 4227073 (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow579 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact676, realises579⟩
-- 10001000000000010000001: sum(misra-e0, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness581 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises581 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  Core.mk_realises 4227089 (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow581 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact700, realises581⟩
-- 11001000000000010000001: sum(misra-e0, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness582 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) := ⟨fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises582 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  Core.mk_realises 4227091 (dec_true fact701) (dec_true fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow582 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)), inferInstance, fact724, realises582⟩
-- 00001110000000010000001: sum(misra-e0, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness587 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises587 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4227184 : Nat).testBit i.val) :=
  Core.mk_realises 4227184 (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow587 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact748, realises587⟩
-- 10001110000000010000001: closed-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness588 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) := ⟨fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises588 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  Core.mk_realises 4227185 (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow588 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)), inferInstance, fact772, realises588⟩
-- 11111110000000010000001: misra-e0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness591 : (TopologyByExample.TDSpace TopologyByExample.MisraE0) ∧ (T1Space TopologyByExample.MisraE0) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraE0) ∧ (T2Space TopologyByExample.MisraE0) ∧ (TopologyByExample.DSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraE0) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0)) ∧ (¬(CompactSpace TopologyByExample.MisraE0)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraE0)) ∧ (¬(PrespectralSpace TopologyByExample.MisraE0)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraE0) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraE0)) ∧ (¬(Finite TopologyByExample.MisraE0)) ∧ (¬(Countable TopologyByExample.MisraE0)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraE0)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraE0)) ∧ (BaireSpace TopologyByExample.MisraE0) := ⟨fact14, fact8, fact17, fact7, fact85, fact504, fact28, fact12, fact15, fact24, fact26, fact32, fact35, fact31, fact23, fact222, fact40, fact22, fact45, fact48, fact51, fact53, fact448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises591 : Core.studyRow (TopologyByExample.MisraE0) = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  Core.mk_realises 4227199 (dec_true fact14) (dec_true fact8) (dec_true fact17) (dec_true fact7) (dec_true fact85) (dec_true fact504) (dec_true fact28) (dec_false fact12) (dec_false fact15) (dec_false fact24) (dec_false fact26) (dec_false fact32) (dec_false fact35) (dec_false fact31) (dec_false fact23) (dec_true fact222) (dec_false fact40) (dec_false fact22) (dec_false fact45) (dec_false fact48) (dec_false fact51) (dec_false fact53) (dec_true fact448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow591 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraE0), inferInstance, fact19, realises591⟩
-- 00000000000010010000001: closed-extension(open-extension(sum(misra-e0, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness595 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact773, fact775, fact777, fact781, fact774, fact776, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact799, fact800, fact801, fact797, fact802, fact803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises595 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  Core.mk_realises 4231168 (dec_false fact773) (dec_false fact775) (dec_false fact777) (dec_false fact781) (dec_false fact774) (dec_false fact776) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791) (dec_false fact792) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact797) (dec_false fact802) (dec_true fact803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow595 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact804, realises595⟩
-- 10001000000010010000001: open-extension(sum(misra-e0, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness598 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) := ⟨fact805, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises598 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  Core.mk_realises 4231185 (dec_true fact805) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow598 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))), inferInstance, fact829, realises598⟩
-- 10001110000010010000001: open-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness603 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) := ⟨fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises603 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  Core.mk_realises 4231281 (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow603 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraE0)), inferInstance, fact853, realises603⟩
-- 11001110000000010001001: sum(metric-fan, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness711 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises711 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  Core.mk_realises 4751475 (dec_true fact854) (dec_true fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_true fact859) (dec_true fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow711 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact877, realises711⟩
-- 00001110000101000000101: sum(long-ray, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness760 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises760 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  Core.mk_realises 5253232 (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_true fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_false fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_false fact899) (dec_true fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow760 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact901, realises760⟩
-- 11111110000000010100101: michael-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness884 : (TopologyByExample.TDSpace TopologyByExample.MichaelLine) ∧ (T1Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.KCSpace TopologyByExample.MichaelLine) ∧ (T2Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.DSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.MichaelLine) ∧ (¬(AlexandrovDiscrete TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(CompactSpace TopologyByExample.MichaelLine)) ∧ (¬(LocallyCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(PrespectralSpace TopologyByExample.MichaelLine)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MichaelLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine)) ∧ (ZeroDimensionalSpace TopologyByExample.MichaelLine) ∧ (¬(Finite TopologyByExample.MichaelLine)) ∧ (¬(Countable TopologyByExample.MichaelLine)) ∧ (FirstCountableTopology TopologyByExample.MichaelLine) ∧ (¬(SecondCountableTopology TopologyByExample.MichaelLine)) ∧ (BaireSpace TopologyByExample.MichaelLine) := ⟨fact905, fact904, fact906, fact903, fact907, fact908, fact909, fact912, fact913, fact915, fact914, fact916, fact917, fact911, fact918, fact919, fact920, fact921, fact923, fact926, fact927, fact928, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises884 : Core.studyRow (TopologyByExample.MichaelLine) = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  Core.mk_realises 5406847 (dec_true fact905) (dec_true fact904) (dec_true fact906) (dec_true fact903) (dec_true fact907) (dec_true fact908) (dec_true fact909) (dec_false fact912) (dec_false fact913) (dec_false fact915) (dec_false fact914) (dec_false fact916) (dec_false fact917) (dec_false fact911) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_true fact921) (dec_false fact923) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_true fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow884 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MichaelLine), inferInstance, fact930, realises884⟩
-- 11001110000000000000111: product(metric-fan, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness894 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact931, fact932, fact934, fact935, fact936, fact938, fact937, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact953, fact955, fact956⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises894 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  Core.mk_realises 7340147 (dec_true fact931) (dec_true fact932) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_true fact938) (dec_true fact937) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact953) (dec_true fact955) (dec_true fact956)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow894 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact957, realises894⟩
-- 10001110000010000000111: open-extension(product(metric-fan, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness901 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact958, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises901 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  Core.mk_realises 7344241 (dec_true fact958) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_true fact964) (dec_true fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_true fact979) (dec_true fact980) (dec_true fact981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow901 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact982, realises901⟩
-- 00000000000101100000111: sum(nat-top-scott, sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness927 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact983, fact984, fact985, fact986, fact988, fact990, fact992, fact993, fact997, fact1000, fact1003, fact1006, fact1008, fact1011, fact1014, fact1016, fact1018, fact1019, fact1020, fact1023, fact1025, fact1027, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises927 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  Core.mk_realises 7366656 (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact988) (dec_false fact990) (dec_false fact992) (dec_false fact993) (dec_false fact997) (dec_false fact1000) (dec_false fact1003) (dec_true fact1006) (dec_false fact1008) (dec_true fact1011) (dec_true fact1014) (dec_false fact1016) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1023) (dec_true fact1025) (dec_true fact1027) (dec_true fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow927 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1031, realises927⟩
-- 10000000000101100000111: sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness928 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1032, fact1033, fact1034, fact1035, fact987, fact989, fact991, fact1037, fact996, fact999, fact1002, fact1005, fact1007, fact1010, fact1013, fact1015, fact1017, fact1038, fact1039, fact1022, fact1024, fact1026, fact1028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises928 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  Core.mk_realises 7366657 (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact987) (dec_false fact989) (dec_false fact991) (dec_false fact1037) (dec_false fact996) (dec_false fact999) (dec_false fact1002) (dec_true fact1005) (dec_false fact1007) (dec_true fact1010) (dec_true fact1013) (dec_false fact1015) (dec_false fact1017) (dec_false fact1038) (dec_false fact1039) (dec_false fact1022) (dec_true fact1024) (dec_true fact1026) (dec_true fact1028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow928 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1030, realises928⟩
-- 00000000000111100000111: sum(nat-top-scott, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness939 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1053, fact1054, fact1055, fact1056, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises939 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  Core.mk_realises 7370752 (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_true fact1063) (dec_true fact1064)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow939 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1065, realises939⟩
-- 10000000000111100000111: product(nat-two-tops-alexandrov, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness940 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared00.fact830, Shared00.fact833, Shared00.fact821, Shared00.fact834, Shared00.fact817, Shared00.fact835, Shared00.fact828, fact1036, fact995, fact998, fact1001, fact1004, fact1052, fact1009, fact1012, Shared00.fact815, fact1057, fact1066, fact1067, fact1021, Shared00.fact820, Shared00.fact824, Shared00.fact814⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises940 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  Core.mk_realises 7370753 (dec_true Shared00.fact830) (dec_false Shared00.fact833) (dec_false Shared00.fact821) (dec_false Shared00.fact834) (dec_false Shared00.fact817) (dec_false Shared00.fact835) (dec_false Shared00.fact828) (dec_false fact1036) (dec_false fact995) (dec_false fact998) (dec_false fact1001) (dec_true fact1004) (dec_true fact1052) (dec_true fact1009) (dec_true fact1012) (dec_false Shared00.fact815) (dec_false fact1057) (dec_false fact1066) (dec_false fact1067) (dec_false fact1021) (dec_true Shared00.fact820) (dec_true Shared00.fact824) (dec_true Shared00.fact814)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow940 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact831, realises940⟩
-- 00000000000000000001111: sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1015 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1069, fact1071, fact1073, fact1075, fact1077, fact1079, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1091, fact1092, fact1094, fact1095, fact1097, fact1099, fact1101, fact1103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1015 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  Core.mk_realises 7864320 (dec_false fact1069) (dec_false fact1071) (dec_false fact1073) (dec_false fact1075) (dec_false fact1077) (dec_false fact1079) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1091) (dec_false fact1092) (dec_false fact1094) (dec_false fact1095) (dec_true fact1097) (dec_true fact1099) (dec_true fact1101) (dec_true fact1103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1015 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1105, realises1015⟩
-- 10000000000000000001111: sum(metric-fan, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1016 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1016 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  Core.mk_realises 7864321 (dec_true fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1126) (dec_true fact1127) (dec_true fact1128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1016 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1129, realises1016⟩
-- 00001110000000000001111: sum(metric-fan, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1019 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1019 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  Core.mk_realises 7864432 (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_true fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1019 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1153, realises1019⟩
-- 10001110000000000001111: product(metric-fan, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1020 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1154, fact1155, fact1156, fact1157, fact1158, fact1160, fact1159, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1020 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  Core.mk_realises 7864433 (dec_true fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_true fact1160) (dec_true fact1159) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_true fact1174) (dec_true fact1175) (dec_true fact1176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1020 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1177, realises1020⟩
-- 11001110000000000001111: sum(metric-fan, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1021 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1021 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  Core.mk_realises 7864435 (dec_true fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_true fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_true fact1198) (dec_true fact1199) (dec_true fact1200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1021 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1201, realises1021⟩
-- 00000000000010000001111: open-extension(sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1022 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1202, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1022 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  Core.mk_realises 7868416 (dec_false fact1202) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_true fact1223) (dec_true fact1224) (dec_true fact1225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1022 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1226, realises1022⟩
-- 10000000000010000001111: sum(nat-two-tops-alexandrov, open-extension(product(metric-fan, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1023 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1236, fact1238, fact1240, fact1242, fact1244, fact1246, fact1248, fact1250, fact1252, fact1254, fact1255, fact1256, fact1258, fact1260, fact1262, fact1264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1023 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  Core.mk_realises 7868417 (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1236) (dec_false fact1238) (dec_false fact1240) (dec_false fact1242) (dec_false fact1244) (dec_true fact1246) (dec_false fact1248) (dec_false fact1250) (dec_false fact1252) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1258) (dec_true fact1260) (dec_true fact1262) (dec_true fact1264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1023 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1266, realises1023⟩
-- 00001110000010000001111: open-extension(sum(metric-fan, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1026 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1267, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1026 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  Core.mk_realises 7868528 (dec_false fact1267) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_true fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1026 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1291, realises1026⟩
-- 10001110000010000001111: open-extension(sum(metric-fan, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1027 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1292, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1027 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  Core.mk_realises 7868529 (dec_true fact1292) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_true fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1027 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1316, realises1027⟩
-- 00000000111101100001111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1039 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1327, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1039 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  Core.mk_realises 7892736 (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_true fact1327) (dec_true fact1329) (dec_true fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_true fact1339) (dec_true fact1340) (dec_true fact1341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1039 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1342, realises1039⟩
-- 10000001111101100001111: sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1041 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1343, Shared01.fact1050, Shared01.fact1033, Shared01.fact1051, Shared01.fact1027, Shared01.fact1052, Shared01.fact1047, fact1344, Shared01.fact1042, fact1326, fact1328, Shared01.fact1022, Shared01.fact1017, Shared01.fact1035, Shared01.fact1020, Shared01.fact1015, Shared01.fact1037, Shared01.fact1053, Shared01.fact1028, Shared01.fact1026, Shared01.fact1032, Shared01.fact1046, Shared01.fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1041 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  Core.mk_realises 7892865 (dec_true fact1343) (dec_false Shared01.fact1050) (dec_false Shared01.fact1033) (dec_false Shared01.fact1051) (dec_false Shared01.fact1027) (dec_false Shared01.fact1052) (dec_false Shared01.fact1047) (dec_true fact1344) (dec_true Shared01.fact1042) (dec_true fact1326) (dec_true fact1328) (dec_true Shared01.fact1022) (dec_false Shared01.fact1017) (dec_true Shared01.fact1035) (dec_true Shared01.fact1020) (dec_false Shared01.fact1015) (dec_false Shared01.fact1037) (dec_false Shared01.fact1053) (dec_false Shared01.fact1028) (dec_true Shared01.fact1026) (dec_true Shared01.fact1032) (dec_true Shared01.fact1046) (dec_true Shared01.fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1041 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared01.fact1049, realises1041⟩
-- 00000000111111100001111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1054 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1068, fact1070, fact1072, fact1074, fact1076, fact1078, fact1080, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1090, fact1353, fact1093, fact1354, fact1096, fact1098, fact1100, fact1102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1054 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  Core.mk_realises 7896832 (dec_false fact1068) (dec_false fact1070) (dec_false fact1072) (dec_false fact1074) (dec_false fact1076) (dec_false fact1078) (dec_false fact1080) (dec_false fact1345) (dec_true fact1346) (dec_true fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350) (dec_true fact1351) (dec_true fact1352) (dec_false fact1090) (dec_false fact1353) (dec_false fact1093) (dec_false fact1354) (dec_true fact1096) (dec_true fact1098) (dec_true fact1100) (dec_true fact1102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1054 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1104, realises1054⟩
-- 10000001111111100001111: sum(poset-two-zeros, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1056 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1056 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  Core.mk_realises 7896961 (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366) (dec_true fact1367) (dec_true fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376) (dec_true fact1377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1056 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1378, realises1056⟩
-- 00000000000000010001111: sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1058 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1380, fact1382, fact1384, fact1386, fact1388, fact1390, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1402, fact1403, fact1405, fact1406, fact1408, fact1410, fact1412, fact1414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1058 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  Core.mk_realises 7897088 (dec_false fact1380) (dec_false fact1382) (dec_false fact1384) (dec_false fact1386) (dec_false fact1388) (dec_false fact1390) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1402) (dec_false fact1403) (dec_false fact1405) (dec_false fact1406) (dec_true fact1408) (dec_true fact1410) (dec_true fact1412) (dec_true fact1414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1058 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1416, realises1058⟩
-- 10000000000000010001111: sum(metric-fan, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1059 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1059 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  Core.mk_realises 7897089 (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1059 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1440, realises1059⟩
-- 00001110000000010001111: sum(metric-fan, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1062 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1062 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  Core.mk_realises 7897200 (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1446) (dec_true fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1062 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1464, realises1062⟩
-- 00000000000010010001111: open-extension(sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1065 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1465, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1065 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  Core.mk_realises 7901184 (dec_false fact1465) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1065 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1489, realises1065⟩
-- 10000000000010010001111: open-extension(sum(metric-fan, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1066 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1490, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1066 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  Core.mk_realises 7901185 (dec_true fact1490) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1066 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1514, realises1066⟩
-- 00001110000010010001111: open-extension(sum(metric-fan, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1069 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1515, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1069 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  Core.mk_realises 7901296 (dec_false fact1515) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1069 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1539, realises1069⟩
-- 10001110000010010001111: open-extension(metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1070 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) := ⟨fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1070 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)) = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  Core.mk_realises 7901297 (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1070 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MetricFan)), inferInstance, fact1563, realises1070⟩
-- 00000000111101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1081 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1564, fact1565, fact1566, fact1567, fact1569, fact1571, fact1573, fact1574, fact1576, fact1578, fact1580, fact1582, fact1584, fact1586, fact1588, fact1590, fact1592, fact1593, fact1594, fact1596, fact1598, fact1600, fact1602⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1081 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  Core.mk_realises 7925504 (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1569) (dec_false fact1571) (dec_false fact1573) (dec_false fact1574) (dec_true fact1576) (dec_true fact1578) (dec_true fact1580) (dec_true fact1582) (dec_false fact1584) (dec_true fact1586) (dec_true fact1588) (dec_true fact1590) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1596) (dec_true fact1598) (dec_true fact1600) (dec_true fact1602)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1081 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1604, realises1081⟩
-- 10000001111101110001111: sum(khalimsky-line, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1083 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1605, fact1606, fact1607, fact1608, fact1568, fact1570, fact1572, fact1609, fact1575, fact1577, fact1579, fact1581, fact1583, fact1585, fact1587, fact1589, fact1591, fact1610, fact1611, fact1595, fact1597, fact1599, fact1601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1083 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  Core.mk_realises 7925633 (dec_true fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1568) (dec_false fact1570) (dec_false fact1572) (dec_true fact1609) (dec_true fact1575) (dec_true fact1577) (dec_true fact1579) (dec_true fact1581) (dec_false fact1583) (dec_true fact1585) (dec_true fact1587) (dec_true fact1589) (dec_false fact1591) (dec_false fact1610) (dec_false fact1611) (dec_true fact1595) (dec_true fact1597) (dec_true fact1599) (dec_true fact1601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1083 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1603, realises1083⟩
-- 00000000111111110001111: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1095 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1612, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1095 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  Core.mk_realises 7929600 (dec_false fact1612) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_true fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1095 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1637, realises1095⟩
-- 10000001111111110001111: open-extension(sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1097 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1638, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1097 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  Core.mk_realises 7929729 (dec_true fact1638) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1097 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1663, realises1097⟩
-- 00000000111111111001111: sum(nat-top-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1108 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1379, fact1381, fact1383, fact1385, fact1387, fact1389, fact1391, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1401, fact1672, fact1404, fact1673, fact1407, fact1409, fact1411, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1108 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  Core.mk_realises 7995136 (dec_false fact1379) (dec_false fact1381) (dec_false fact1383) (dec_false fact1385) (dec_false fact1387) (dec_false fact1389) (dec_false fact1391) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1401) (dec_true fact1672) (dec_false fact1404) (dec_false fact1673) (dec_true fact1407) (dec_true fact1409) (dec_true fact1411) (dec_true fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1415, realises1108⟩
-- 00001110111111111001111: nat-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1109 : (¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T1Space TopologyByExample.NatTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T2Space TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace) ∧ (CompactSpace TopologyByExample.NatTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTopScottSpace) ∧ (PrespectralSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(Finite TopologyByExample.NatTopScottSpace)) ∧ (Countable TopologyByExample.NatTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.NatTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.NatTopScottSpace) ∧ (BaireSpace TopologyByExample.NatTopScottSpace) := ⟨Shared03.fact123, Shared03.fact625, Shared02.fact683, Shared02.fact694, Shared03.fact611, Shared02.fact427, Shared02.fact426, Shared02.fact16, Shared01.fact418, Shared03.fact66, Shared03.fact67, Shared03.fact69, Shared03.fact54, Shared03.fact68, Shared03.fact607, Shared01.fact155, Shared03.fact53, Shared02.fact698, Shared02.fact82, Shared03.fact81, Shared03.fact615, Shared03.fact614, Shared01.fact412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1109 : Core.studyRow (TopologyByExample.NatTopScottSpace) = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  Core.mk_realises 7995248 (dec_false Shared03.fact123) (dec_false Shared03.fact625) (dec_false Shared02.fact683) (dec_false Shared02.fact694) (dec_true Shared03.fact611) (dec_true Shared02.fact427) (dec_true Shared02.fact426) (dec_false Shared02.fact16) (dec_true Shared01.fact418) (dec_true Shared03.fact66) (dec_true Shared03.fact67) (dec_true Shared03.fact69) (dec_true Shared03.fact54) (dec_true Shared03.fact68) (dec_true Shared03.fact607) (dec_true Shared01.fact155) (dec_true Shared03.fact53) (dec_false Shared02.fact698) (dec_false Shared02.fact82) (dec_true Shared03.fact81) (dec_true Shared03.fact615) (dec_true Shared03.fact614) (dec_true Shared01.fact412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTopScottSpace), inferInstance, Shared03.fact129, realises1109⟩
-- 10000001111111111001111: nat-two-tops-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1110 : (TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(T1Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(T2Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (CompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(Finite TopologyByExample.NatTwoTopsAlexSpace)) ∧ (Countable TopologyByExample.NatTwoTopsAlexSpace) ∧ (FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (BaireSpace TopologyByExample.NatTwoTopsAlexSpace) := ⟨Shared02.fact308, Shared02.fact309, Shared02.fact302, Shared02.fact310, Shared02.fact299, Shared02.fact306, Shared02.fact307, Shared02.fact288, Shared02.fact303, Shared02.fact289, Shared02.fact291, Shared02.fact297, Shared02.fact294, Shared02.fact296, Shared02.fact295, Shared02.fact293, Shared02.fact292, Shared02.fact312, Shared02.fact300, Shared02.fact298, Shared02.fact301, Shared02.fact304, Shared02.fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1110 : Core.studyRow (TopologyByExample.NatTwoTopsAlexSpace) = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  Core.mk_realises 7995265 (dec_true Shared02.fact308) (dec_false Shared02.fact309) (dec_false Shared02.fact302) (dec_false Shared02.fact310) (dec_false Shared02.fact299) (dec_false Shared02.fact306) (dec_false Shared02.fact307) (dec_true Shared02.fact288) (dec_true Shared02.fact303) (dec_true Shared02.fact289) (dec_true Shared02.fact291) (dec_true Shared02.fact297) (dec_true Shared02.fact294) (dec_true Shared02.fact296) (dec_true Shared02.fact295) (dec_true Shared02.fact293) (dec_true Shared02.fact292) (dec_false Shared02.fact312) (dec_false Shared02.fact300) (dec_true Shared02.fact298) (dec_true Shared02.fact301) (dec_true Shared02.fact304) (dec_true Shared02.fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTwoTopsAlexSpace), inferInstance, Shared02.fact305, realises1110⟩
-- 11111110000000010101111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1111 : (TopologyByExample.TDSpace TopologyByExample.MetricFan) ∧ (T1Space TopologyByExample.MetricFan) ∧ (TopologyByExample.KCSpace TopologyByExample.MetricFan) ∧ (T2Space TopologyByExample.MetricFan) ∧ (TopologyByExample.DSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.SoberSpace TopologyByExample.MetricFan) ∧ (¬(AlexandrovDiscrete TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (¬(PrespectralSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MetricFan) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan)) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (¬(Finite TopologyByExample.MetricFan)) ∧ (Countable TopologyByExample.MetricFan) ∧ (FirstCountableTopology TopologyByExample.MetricFan) ∧ (SecondCountableTopology TopologyByExample.MetricFan) ∧ (BaireSpace TopologyByExample.MetricFan) := ⟨Shared00.fact317, Shared00.fact313, Shared00.fact305, Shared00.fact304, Shared00.fact314, Shared00.fact320, Shared00.fact310, Shared00.fact297, Shared00.fact318, Shared00.fact300, Shared00.fact299, Shared00.fact311, Shared00.fact308, Shared00.fact296, Shared00.fact309, Shared00.fact306, Shared00.fact316, fact1674, Shared00.fact315, Shared00.fact312, fact952, fact954, Shared00.fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1111 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  Core.mk_realises 8028287 (dec_true Shared00.fact317) (dec_true Shared00.fact313) (dec_true Shared00.fact305) (dec_true Shared00.fact304) (dec_true Shared00.fact314) (dec_true Shared00.fact320) (dec_true Shared00.fact310) (dec_false Shared00.fact297) (dec_false Shared00.fact318) (dec_false Shared00.fact300) (dec_false Shared00.fact299) (dec_false Shared00.fact311) (dec_false Shared00.fact308) (dec_false Shared00.fact296) (dec_false Shared00.fact309) (dec_true Shared00.fact306) (dec_false Shared00.fact316) (dec_true fact1674) (dec_false Shared00.fact315) (dec_true Shared00.fact312) (dec_true fact952) (dec_true fact954) (dec_true Shared00.fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, Shared00.fact319, realises1111⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
