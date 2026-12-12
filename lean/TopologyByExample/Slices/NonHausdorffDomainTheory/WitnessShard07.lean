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
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp34 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp37 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp38 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp39 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp42 := (TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp43 := (TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)
private noncomputable abbrev sp45 := (TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp47 := (TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp48 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp49 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp50 := (TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp51 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp52 := (TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp53 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp54 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp55 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp56 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp58 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp59 := TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.MetricFan)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp62 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp63 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact631 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1 : ¬(T1Space (sp20)) :=
  propLogic55 _ _ _ Shared03.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact624 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact3 : ¬(T2Space (sp20)) :=
  propLogic55 _ _ _ Shared03.fact635 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact620 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact636 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact7 : T2Space TopologyByExample.MisraE0 := inferInstance
private theorem fact8 : T1Space TopologyByExample.MisraE0 :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact9 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
private theorem fact10 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact11 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
private theorem fact12 : ¬(AlexandrovDiscrete TopologyByExample.MisraE0) :=
  propLogic12 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact13 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic59 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact14 : TopologyByExample.TDSpace TopologyByExample.MisraE0 :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact15 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0) :=
  propLogic7 _ _ _ fact14 fact12 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact16 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic59 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact17 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
private theorem fact18 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact19 : T0Space TopologyByExample.MisraE0 :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact20 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
private theorem fact21 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) :=
  propLogic27 _ _ _ fact19 fact21 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraE0)))
private theorem fact23 : ¬(PrespectralSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ _ fact17 fact22 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact24 : ¬(TopologyByExample.BSpace TopologyByExample.MisraE0) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact25 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic59 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.CSpace TopologyByExample.MisraE0) :=
  propLogic7 _ _ _ fact14 fact12 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact27 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic59 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.SoberSpace TopologyByExample.MisraE0 :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact29 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic0 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact30 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic28 _ _ _ fact7 fact29 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
private theorem fact31 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact32 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0) :=
  propLogic17 _ _ _ fact28 fact31 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact33 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic59 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact35 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact36 : ¬(CompactSpace (sp20)) :=
  propLogic59 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic59 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp20)) :=
  propLogic59 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact614 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic59 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic59 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraE0.not_countableChainCondition
private theorem fact44 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraE0)))
private theorem fact45 : ¬(Finite TopologyByExample.MisraE0) :=
  propLogic91 _ _ _ fact7 fact44 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraE0)))
private theorem fact46 : ¬(Finite (sp20)) :=
  propLogic59 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraE0)))
private theorem fact48 : ¬(Countable TopologyByExample.MisraE0) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraE0)))
private theorem fact49 : ¬(Countable (sp20)) :=
  propLogic59 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact50 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact51 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic92 _ _ _ _ fact50 fact8 fact11 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact52 : ¬(FirstCountableTopology (sp20)) :=
  propLogic59 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact53 : ¬(SecondCountableTopology TopologyByExample.MisraE0) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraE0)))
private theorem fact54 : ¬(SecondCountableTopology (sp20)) :=
  propLogic59 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact55 : ¬(BaireSpace (sp20)) :=
  propLogic55 _ _ _ Shared03.fact613 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact56 : T0Space (sp20) :=
  propLogic72 _ _ _ fact19 Shared03.fact632 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact57 : TopologyByExample.TDSpace (sp32) :=
  propLogic72 _ _ _ fact14 Shared01.fact865 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(T1Space (sp32)) :=
  propLogic55 _ _ _ Shared01.fact868 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic55 _ _ _ Shared01.fact860 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : ¬(T2Space (sp32)) :=
  propLogic55 _ _ _ Shared01.fact870 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic55 _ _ _ Shared01.fact854 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic55 _ _ _ Shared01.fact871 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic55 _ _ _ Shared01.fact864 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic59 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic59 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic59 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic59 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic59 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(CompactSpace (sp32)) :=
  propLogic59 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic59 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : ¬(PrespectralSpace (sp32)) :=
  propLogic59 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic55 _ _ _ Shared01.fact842 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic59 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact74 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic59 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact75 : ¬(Finite (sp32)) :=
  propLogic59 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact76 : ¬(Countable (sp32)) :=
  propLogic59 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact77 : ¬(FirstCountableTopology (sp32)) :=
  propLogic59 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact78 : ¬(SecondCountableTopology (sp32)) :=
  propLogic59 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact79 : ¬(BaireSpace (sp32)) :=
  propLogic55 _ _ _ Shared01.fact836 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact80 : T0Space (sp32) :=
  propLogic72 _ _ _ fact19 Shared01.fact867 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact81 : TopologyByExample.TDSpace (sp28) :=
  propLogic73 _ _ _ fact14 Shared03.fact504 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact82 : ¬(T1Space (sp28)) :=
  propLogic71 _ _ _ Shared03.fact507 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact83 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact493 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact84 : ¬(T2Space (sp28)) :=
  propLogic71 _ _ _ Shared03.fact509 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact85 : TopologyByExample.DSpace TopologyByExample.MisraE0 :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact86 : TopologyByExample.DSpace (sp28) :=
  propLogic73 _ _ _ fact85 Shared03.fact485 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact510 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact88 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic71 _ _ _ Shared03.fact501 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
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
  propLogic71 _ _ _ Shared03.fact475 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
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
  propLogic71 _ _ _ Shared03.fact472 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact105 : T0Space (sp28) :=
  propLogic73 _ _ _ fact19 Shared03.fact505 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact106 : TopologyByExample.TDSpace (sp34) :=
  propLogic73 _ _ _ fact14 Shared03.fact454 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact107 : T1Space (sp34) :=
  propLogic73 _ _ _ fact8 Shared03.fact458 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact442 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact109 : ¬(T2Space (sp34)) :=
  propLogic71 _ _ _ Shared03.fact460 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact110 : TopologyByExample.DSpace (sp34) :=
  propLogic73 _ _ _ fact85 Shared03.fact433 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact111 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact461 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact112 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact451 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact113 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic70 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic70 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact115 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic70 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact116 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic70 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic70 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact118 : ¬(CompactSpace (sp34)) :=
  propLogic70 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact119 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic70 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact120 : ¬(PrespectralSpace (sp34)) :=
  propLogic70 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact416 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic70 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic70 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact124 : ¬(Finite (sp34)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact125 : ¬(Countable (sp34)) :=
  propLogic70 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact126 : ¬(FirstCountableTopology (sp34)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact127 : ¬(SecondCountableTopology (sp34)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact128 : ¬(BaireSpace (sp34)) :=
  propLogic71 _ _ _ Shared03.fact413 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact129 : T0Space (sp34) :=
  propLogic73 _ _ _ fact19 Shared03.fact457 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact130 : TopologyByExample.TDSpace (sp36) :=
  propLogic9 _ _ _ Shared02.fact396 Shared03.fact503 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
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
private theorem fact133 : ¬(T1Space (sp36)) :=
  have _h253 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h255 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ Shared03.fact506 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact134 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h258 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h259 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic93 _ _ _ Shared00.fact208 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact135 : ¬(T2Space (sp36)) :=
  have _h262 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h263 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ Shared00.fact215 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact136 : TopologyByExample.DSpace (sp36) :=
  propLogic9 _ _ _ Shared02.fact417 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact137 : TopologyByExample.SoberSpace (sp36) :=
  propLogic9 _ _ _ Shared02.fact412 Shared03.fact569 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact138 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp36)))
private theorem fact139 : ¬(AlexandrovDiscrete (sp36)) :=
  have _h272 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h273 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact393 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h276 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h277 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic47 _ _ _ _ _ Shared02.fact422 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact141 : ¬(TopologyByExample.BSpace (sp36)) :=
  have _h280 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h281 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact398 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact142 : ¬(TopologyByExample.CSpace (sp36)) :=
  have _h284 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h285 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact397 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact143 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  have _h288 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h289 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact413 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact144 : ¬(CompactSpace (sp36)) :=
  have _h292 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h293 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact406 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact145 : ¬(LocallyCompactSpace (sp36)) :=
  have _h296 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h297 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic45 _ _ _ Shared02.fact410 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact146 : ¬(PrespectralSpace (sp36)) :=
  have _h300 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h301 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact411 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact147 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  have _h304 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h305 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic43 _ _ _ _ _ Shared03.fact474 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact148 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  have _h308 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h309 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact421 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact149 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h312 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h313 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact428 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact150 : ¬(Finite (sp36)) :=
  have _h316 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h317 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact419 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact151 : ¬(Countable (sp36)) :=
  have _h320 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h321 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared02.fact416 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact152 : ¬(FirstCountableTopology (sp36)) :=
  have _h324 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic44 _ _ Shared02.fact420 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact153 : ¬(SecondCountableTopology (sp36)) :=
  have _h327 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic44 _ _ Shared02.fact423 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact154 : ¬(BaireSpace (sp36)) :=
  have _h330 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h331 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic42 _ _ _ _ _ _ _ Shared02.fact401 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact155 : T0Space (sp36) :=
  propLogic9 _ _ _ Shared02.fact424 Shared03.fact502 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact156 : TopologyByExample.TDSpace (sp37) :=
  propLogic10 _ _ _ Shared02.fact396 Shared03.fact453 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact157 : T1Space (sp37) :=
  propLogic10 _ _ _ Shared02.fact395 Shared03.fact398 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition158 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h341 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h341
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h340 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h342 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic58 _ _ _ Shared03.fact441 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact160 : ¬(T2Space (sp37)) :=
  have _h345 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h346 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact459 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact161 : TopologyByExample.DSpace (sp37) :=
  propLogic10 _ _ _ Shared02.fact417 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact162 : TopologyByExample.SoberSpace (sp37) :=
  propLogic10 _ _ _ Shared02.fact412 Shared02.fact48 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact163 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic4 _ _ fact162 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp37)))
private theorem fact164 : ¬(AlexandrovDiscrete (sp37)) :=
  have _h355 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h356 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact401 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact165 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have _h359 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h360 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic60 _ _ _ _ _ Shared03.fact446 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact166 : ¬(TopologyByExample.BSpace (sp37)) :=
  have _h363 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h364 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact406 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact167 : ¬(TopologyByExample.CSpace (sp37)) :=
  have _h367 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h368 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact405 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact168 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  have _h371 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h372 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic59 _ _ _ Shared02.fact413 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : ¬(CompactSpace (sp37)) :=
  have _h375 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h376 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic59 _ _ _ Shared02.fact406 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact170 : ¬(LocallyCompactSpace (sp37)) :=
  have _h379 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h380 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic99 _ _ _ Shared02.fact410 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact171 : ¬(PrespectralSpace (sp37)) :=
  have _h383 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h384 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic59 _ _ _ Shared02.fact411 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact172 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have _h387 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h388 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic85 _ _ _ _ _ Shared03.fact415 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact173 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have _h391 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h392 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact444 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact174 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h395 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h396 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact399 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact175 : ¬(Finite (sp37)) :=
  have _h399 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact434 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact176 : ¬(Countable (sp37)) :=
  have _h403 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h404 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact429 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact177 : ¬(FirstCountableTopology (sp37)) :=
  have _h407 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic44 _ _ Shared02.fact420 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact178 : ¬(SecondCountableTopology (sp37)) :=
  have _h410 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic44 _ _ Shared02.fact423 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact179 : ¬(BaireSpace (sp37)) :=
  have _h413 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h414 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic96 _ _ _ _ _ _ _ Shared02.fact401 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact180 : T0Space (sp37) :=
  propLogic10 _ _ _ Shared02.fact424 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact181 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic30 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp20)))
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
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact185 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h427 : Nonempty (sp20) := condition183
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact186 : ¬(T2Space (sp9)) :=
  have _h430 : Nonempty (sp20) := condition183
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact187 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic30 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact188 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic30 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact189 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic30 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact190 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic30 _ _ fact13 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact191 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic30 _ _ fact16 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact192 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic30 _ _ fact25 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact193 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic30 _ _ fact27 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact194 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic30 _ _ fact33 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact195 : CompactSpace (sp9) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact196 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic30 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact197 : ¬(PrespectralSpace (sp9)) :=
  propLogic30 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact198 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic30 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact199 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic30 _ _ fact41 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact200 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h459 : Nonempty (sp20) := condition183
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact201 : ¬(Finite (sp9)) :=
  propLogic30 _ _ fact46 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact202 : ¬(Countable (sp9)) :=
  propLogic30 _ _ fact49 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact203 : ¬(FirstCountableTopology (sp9)) :=
  propLogic30 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact204 : ¬(SecondCountableTopology (sp9)) :=
  propLogic30 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact205 : ¬(BaireSpace (sp9)) :=
  propLogic30 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact206 : T0Space (sp9) :=
  propLogic6 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact207 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic51 _ _ _ Shared03.fact630 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact208 : ¬(T1Space (sp56)) :=
  propLogic51 _ _ _ Shared03.fact633 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact209 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic51 _ _ _ Shared01.fact888 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact210 : ¬(T2Space (sp56)) :=
  propLogic51 _ _ _ Shared01.fact894 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact211 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic51 _ _ _ Shared03.fact619 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact212 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic51 _ _ _ Shared03.fact627 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact213 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic51 _ _ _ Shared03.fact628 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact214 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic46 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact215 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic46 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact216 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic46 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact217 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic46 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact218 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact219 : ¬(CompactSpace (sp56)) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact220 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact221 : ¬(PrespectralSpace (sp56)) :=
  propLogic46 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact222 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact223 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic69 _ _ _ fact222 Shared03.fact999 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic46 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic46 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact226 : ¬(Finite (sp56)) :=
  propLogic46 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact227 : ¬(Countable (sp56)) :=
  propLogic46 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact228 : ¬(FirstCountableTopology (sp56)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact229 : ¬(SecondCountableTopology (sp56)) :=
  propLogic46 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact230 : ¬(BaireSpace (sp56)) :=
  propLogic51 _ _ _ Shared03.fact611 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact231 : T0Space (sp56) :=
  propLogic69 _ _ _ fact19 Shared03.fact626 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact232 : TopologyByExample.TDSpace (sp57) :=
  propLogic69 _ _ _ fact14 Shared03.fact286 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact233 : ¬(T1Space (sp57)) :=
  propLogic51 _ _ _ Shared03.fact558 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact728 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact235 : ¬(T2Space (sp57)) :=
  propLogic51 _ _ _ Shared03.fact739 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact236 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact88 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact237 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact283 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact238 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact284 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact239 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic46 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact240 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic46 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact241 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic46 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact242 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic46 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact243 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact244 : ¬(CompactSpace (sp57)) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact245 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact246 : ¬(PrespectralSpace (sp57)) :=
  propLogic46 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact247 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic69 _ _ _ fact222 Shared03.fact265 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact248 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic46 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic46 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact250 : ¬(Finite (sp57)) :=
  propLogic46 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact251 : ¬(Countable (sp57)) :=
  propLogic46 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact252 : ¬(FirstCountableTopology (sp57)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact253 : ¬(SecondCountableTopology (sp57)) :=
  propLogic46 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact254 : ¬(BaireSpace (sp57)) :=
  propLogic51 _ _ _ Shared03.fact525 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact255 : T0Space (sp57) :=
  propLogic69 _ _ _ fact19 Shared03.fact133 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact256 : TopologyByExample.TDSpace (sp38) :=
  propLogic69 _ _ _ fact14 Shared00.fact262 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact257 : ¬(T1Space (sp38)) :=
  propLogic51 _ _ _ Shared00.fact265 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact258 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact255 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact259 : ¬(T2Space (sp38)) :=
  propLogic51 _ _ _ Shared00.fact266 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact260 : TopologyByExample.DSpace (sp38) :=
  propLogic69 _ _ _ fact85 Shared00.fact247 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact261 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact267 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact262 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact261 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact263 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic46 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic46 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact265 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic46 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact266 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic46 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact267 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact268 : ¬(CompactSpace (sp38)) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact269 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact270 : ¬(PrespectralSpace (sp38)) :=
  propLogic46 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact271 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic69 _ _ _ fact222 Shared00.fact240 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact272 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic46 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic46 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact274 : ¬(Finite (sp38)) :=
  propLogic46 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact275 : ¬(Countable (sp38)) :=
  propLogic46 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact276 : ¬(FirstCountableTopology (sp38)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact277 : ¬(SecondCountableTopology (sp38)) :=
  propLogic46 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact278 : ¬(BaireSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact236 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact279 : T0Space (sp38) :=
  propLogic69 _ _ _ fact19 Shared00.fact264 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact280 : TopologyByExample.TDSpace (sp62) :=
  propLogic72 _ _ _ fact14 Shared03.fact452 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact281 : T1Space (sp62) :=
  propLogic72 _ _ _ fact8 Shared03.fact409 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact282 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact492 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact283 : ¬(T2Space (sp62)) :=
  propLogic55 _ _ _ Shared03.fact508 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact284 : TopologyByExample.DSpace (sp62) :=
  propLogic72 _ _ _ fact85 Shared03.fact431 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact285 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact449 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact286 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact450 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact287 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic55 _ _ _ Shared03.fact466 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact288 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact497 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact289 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact470 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact290 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact469 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact291 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic59 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact292 : ¬(CompactSpace (sp62)) :=
  propLogic59 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact293 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic59 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact294 : ¬(PrespectralSpace (sp62)) :=
  propLogic59 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact295 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic72 _ _ _ fact222 Shared01.fact249 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic59 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact512 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact298 : ¬(Finite (sp62)) :=
  propLogic55 _ _ _ Shared03.fact488 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact299 : ¬(Countable (sp62)) :=
  propLogic59 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact300 : ¬(FirstCountableTopology (sp62)) :=
  propLogic59 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact301 : ¬(SecondCountableTopology (sp62)) :=
  propLogic59 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact302 : ¬(BaireSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact412 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact303 : T0Space (sp62) :=
  propLogic72 _ _ _ fact19 Shared03.fact455 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact304 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic30 _ _ fact207 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nonempty (sp56) := by
  have h671 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h671
  have h670 : Nonempty (sp56) := inferInstance
  exact h670
private theorem fact306 : ¬(T1Space (sp31)) :=
  have _h672 : Nonempty (sp56) := condition305
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact307 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h675 : Nonempty (sp56) := condition305
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact308 : ¬(T2Space (sp31)) :=
  have _h678 : Nonempty (sp56) := condition305
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact309 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic30 _ _ fact211 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact310 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic30 _ _ fact212 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact311 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic30 _ _ fact213 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact312 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic30 _ _ fact214 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact313 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic30 _ _ fact215 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact314 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic30 _ _ fact216 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact315 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic30 _ _ fact217 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact316 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic30 _ _ fact218 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact317 : CompactSpace (sp31) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact318 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic30 _ _ fact220 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact319 : ¬(PrespectralSpace (sp31)) :=
  propLogic30 _ _ fact221 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact320 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic6 _ _ fact223 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic30 _ _ fact224 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h707 : Nonempty (sp56) := condition305
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact323 : ¬(Finite (sp31)) :=
  propLogic30 _ _ fact226 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact324 : ¬(Countable (sp31)) :=
  propLogic30 _ _ fact227 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact325 : ¬(FirstCountableTopology (sp31)) :=
  propLogic30 _ _ fact228 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact326 : ¬(SecondCountableTopology (sp31)) :=
  propLogic30 _ _ fact229 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact327 : ¬(BaireSpace (sp31)) :=
  propLogic30 _ _ fact230 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact328 : T0Space (sp31) :=
  propLogic6 _ _ fact231 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact329 : TopologyByExample.TDSpace (sp40) :=
  propLogic6 _ _ fact280 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition330 : Nonempty (sp62) := by
  have h725 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h725
  have h724 : Nonempty (sp62) := inferInstance
  exact h724
private theorem fact331 : ¬(T1Space (sp40)) :=
  have _h726 : Nonempty (sp62) := condition330
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact332 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h729 : Nonempty (sp62) := condition330
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact333 : ¬(T2Space (sp40)) :=
  have _h732 : Nonempty (sp62) := condition330
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact334 : TopologyByExample.DSpace (sp40) :=
  propLogic6 _ _ fact284 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact335 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic30 _ _ fact285 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact336 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic30 _ _ fact286 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact337 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic30 _ _ fact287 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact338 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic30 _ _ fact288 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact339 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic30 _ _ fact289 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact340 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic30 _ _ fact290 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact341 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic30 _ _ fact291 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact342 : CompactSpace (sp40) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact343 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic30 _ _ fact293 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact344 : ¬(PrespectralSpace (sp40)) :=
  propLogic30 _ _ fact294 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact345 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic6 _ _ fact295 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact346 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic30 _ _ fact296 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h761 : Nonempty (sp62) := condition330
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact348 : ¬(Finite (sp40)) :=
  propLogic30 _ _ fact298 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact349 : ¬(Countable (sp40)) :=
  propLogic30 _ _ fact299 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact350 : ¬(FirstCountableTopology (sp40)) :=
  propLogic30 _ _ fact300 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact351 : ¬(SecondCountableTopology (sp40)) :=
  propLogic30 _ _ fact301 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact352 : ¬(BaireSpace (sp40)) :=
  propLogic30 _ _ fact302 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact353 : T0Space (sp40) :=
  propLogic6 _ _ fact303 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact354 : TopologyByExample.TDSpace (sp44) :=
  propLogic6 _ _ Shared02.fact396 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact355 : ¬(T1Space (sp44)) :=
  have _h778 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h781 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact357 : ¬(T2Space (sp44)) :=
  have _h784 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact358 : TopologyByExample.DSpace (sp44) :=
  propLogic6 _ _ Shared02.fact417 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact359 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic6 _ _ Shared02.fact427 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact360 : TopologyByExample.SoberSpace (sp44) :=
  propLogic6 _ _ Shared02.fact412 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact361 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic30 _ _ Shared02.fact393 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic30 _ _ Shared02.fact422 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic30 _ _ Shared02.fact398 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic30 _ _ Shared02.fact397 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact365 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic30 _ _ Shared02.fact413 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact366 : CompactSpace (sp44) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact367 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic30 _ _ Shared02.fact410 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact368 : ¬(PrespectralSpace (sp44)) :=
  propLogic30 _ _ Shared02.fact411 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact369 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic6 _ _ Shared02.fact403 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic30 _ _ Shared02.fact421 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h813 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact372 : ¬(Finite (sp44)) :=
  propLogic30 _ _ Shared02.fact419 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact373 : ¬(Countable (sp44)) :=
  propLogic30 _ _ Shared02.fact416 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact374 : ¬(FirstCountableTopology (sp44)) :=
  propLogic30 _ _ Shared02.fact420 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact375 : ¬(SecondCountableTopology (sp44)) :=
  propLogic30 _ _ Shared02.fact423 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact376 : ¬(BaireSpace (sp44)) :=
  propLogic30 _ _ Shared02.fact401 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact377 : T0Space (sp44) :=
  propLogic6 _ _ Shared02.fact424 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact378 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ Shared03.fact53 Shared03.fact58 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact379 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ Shared03.fact595 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact380 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic30 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact381 : ¬(T1Space (sp7)) :=
  have _h834 : Nonempty (sp20) := condition183
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact382 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h837 : Nonempty (sp20) := condition183
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact383 : ¬(T2Space (sp7)) :=
  have _h840 : Nonempty (sp20) := condition183
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact384 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic30 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact385 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic30 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact386 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic30 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact387 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic76 _ _ fact13 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact388 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic77 _ _ _ fact16 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact389 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic30 _ _ fact25 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact390 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic30 _ _ fact27 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact391 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic30 _ _ fact33 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact392 : ¬(CompactSpace (sp7)) :=
  propLogic30 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact393 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic30 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact394 : ¬(PrespectralSpace (sp7)) :=
  propLogic30 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact395 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic30 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact396 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic30 _ _ fact41 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h869 : Nonempty (sp20) := condition183
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact398 : ¬(Finite (sp7)) :=
  propLogic30 _ _ fact46 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact399 : ¬(Countable (sp7)) :=
  propLogic30 _ _ fact49 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact400 : ¬(FirstCountableTopology (sp7)) :=
  propLogic30 _ _ fact52 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact401 : ¬(SecondCountableTopology (sp7)) :=
  propLogic30 _ _ fact54 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact402 : BaireSpace (sp7) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact403 : T0Space (sp7) :=
  propLogic6 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact404 : TopologyByExample.TDSpace (sp13) :=
  propLogic73 _ _ _ fact14 Shared02.fact579 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact405 : ¬(T1Space (sp13)) :=
  propLogic71 _ _ _ Shared02.fact582 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact567 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact407 : ¬(T2Space (sp13)) :=
  propLogic71 _ _ _ Shared02.fact583 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact408 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact563 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact584 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact577 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact411 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic70 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact412 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic70 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact413 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic70 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact414 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic70 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact415 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic70 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact416 : ¬(CompactSpace (sp13)) :=
  propLogic70 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact417 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic70 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : ¬(PrespectralSpace (sp13)) :=
  propLogic70 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact419 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact551 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact420 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic70 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic70 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact422 : ¬(Finite (sp13)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact423 : ¬(Countable (sp13)) :=
  propLogic70 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact424 : ¬(FirstCountableTopology (sp13)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact425 : ¬(SecondCountableTopology (sp13)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact426 : BaireSpace TopologyByExample.MisraE0 :=
  propLogic5 _ _ fact18 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact427 : BaireSpace (sp13) :=
  propLogic73 _ _ _ fact426 Shared02.fact549 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact428 : T0Space (sp13) :=
  propLogic73 _ _ _ fact19 Shared02.fact580 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : TopologyByExample.TDSpace (sp29) :=
  propLogic73 _ _ _ fact14 Shared03.fact583 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact430 : ¬(T1Space (sp29)) :=
  propLogic71 _ _ _ Shared03.fact585 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic71 _ _ _ Shared03.fact580 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact432 : ¬(T2Space (sp29)) :=
  propLogic71 _ _ _ Shared03.fact586 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact433 : TopologyByExample.DSpace (sp29) :=
  propLogic73 _ _ _ fact85 Shared03.fact578 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact434 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic71 _ _ _ Shared03.fact587 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact435 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic71 _ _ _ Shared03.fact582 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact436 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic70 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic70 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic70 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic70 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact440 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic70 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact441 : ¬(CompactSpace (sp29)) :=
  propLogic70 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact442 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic70 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact443 : ¬(PrespectralSpace (sp29)) :=
  propLogic70 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact444 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic71 _ _ _ Shared03.fact572 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic70 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic70 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact447 : ¬(Finite (sp29)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact448 : ¬(Countable (sp29)) :=
  propLogic70 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact449 : ¬(FirstCountableTopology (sp29)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact450 : ¬(SecondCountableTopology (sp29)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact451 : BaireSpace (sp29) :=
  propLogic73 _ _ _ fact426 Shared03.fact571 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact452 : T0Space (sp29) :=
  propLogic73 _ _ _ fact19 Shared03.fact584 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact453 : TopologyByExample.TDSpace (sp35) :=
  propLogic73 _ _ _ fact14 Shared02.fact699 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact454 : T1Space (sp35) :=
  propLogic73 _ _ _ fact8 Shared02.fact702 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic71 _ _ _ Shared02.fact689 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : ¬(T2Space (sp35)) :=
  propLogic71 _ _ _ Shared02.fact703 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : TopologyByExample.DSpace (sp35) :=
  propLogic73 _ _ _ fact85 Shared02.fact685 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact458 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic71 _ _ _ Shared02.fact704 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact459 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic71 _ _ _ Shared02.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic70 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic70 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact462 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic70 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic70 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic70 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : ¬(CompactSpace (sp35)) :=
  propLogic70 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic70 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : ¬(PrespectralSpace (sp35)) :=
  propLogic70 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic71 _ _ _ Shared02.fact673 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact469 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic70 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic70 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : ¬(Finite (sp35)) :=
  propLogic70 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact472 : ¬(Countable (sp35)) :=
  propLogic70 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : ¬(FirstCountableTopology (sp35)) :=
  propLogic70 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact474 : ¬(SecondCountableTopology (sp35)) :=
  propLogic70 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : BaireSpace (sp35) :=
  propLogic73 _ _ _ fact426 Shared02.fact671 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : T0Space (sp35) :=
  propLogic73 _ _ _ fact19 Shared02.fact701 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact693 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact478 : ¬(T1Space (sp33)) :=
  propLogic55 _ _ _ Shared03.fact696 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact479 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact690 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact480 : ¬(T2Space (sp33)) :=
  propLogic55 _ _ _ Shared03.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact481 : TopologyByExample.DSpace (sp33) :=
  propLogic72 _ _ _ fact85 Shared03.fact687 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact482 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0 :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact483 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic72 _ _ _ fact482 Shared03.fact699 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact484 : TopologyByExample.SoberSpace (sp33) :=
  propLogic72 _ _ _ fact28 Shared03.fact691 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact485 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic59 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact486 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic59 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact487 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic59 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact488 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic59 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact489 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic59 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact490 : ¬(CompactSpace (sp33)) :=
  propLogic59 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact491 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic59 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact492 : ¬(PrespectralSpace (sp33)) :=
  propLogic59 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact493 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic55 _ _ _ Shared03.fact682 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic59 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact495 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic59 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact496 : ¬(Finite (sp33)) :=
  propLogic59 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact497 : ¬(Countable (sp33)) :=
  propLogic59 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact498 : ¬(FirstCountableTopology (sp33)) :=
  propLogic59 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact499 : ¬(SecondCountableTopology (sp33)) :=
  propLogic59 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact500 : BaireSpace (sp33) :=
  propLogic72 _ _ _ fact426 Shared03.fact681 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact501 : T0Space (sp33) :=
  propLogic72 _ _ _ fact19 Shared03.fact694 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact502 : TopologyByExample.TDSpace (sp47) :=
  propLogic9 _ _ _ fact14 Shared03.fact503 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact503 : ¬(T1Space (sp47)) :=
  have _h1082 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1083 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ Shared03.fact506 («conditional_rule.product-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact504 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1086 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1087 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic93 _ _ _ Shared00.fact208 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact505 : ¬(T2Space (sp47)) :=
  have _h1090 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1091 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ Shared00.fact215 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact506 : TopologyByExample.DSpace (sp47) :=
  propLogic9 _ _ _ fact85 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact507 : TopologyByExample.SoberSpace (sp47) :=
  propLogic9 _ _ _ fact28 Shared03.fact569 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact508 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic4 _ _ fact507 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp47)))
private theorem fact509 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h1100 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1101 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact12 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact510 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h1104 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1105 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic47 _ _ _ _ _ fact15 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact511 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h1108 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1109 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact24 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact512 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h1112 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1113 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact26 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact513 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  have _h1116 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1117 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact32 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact514 : ¬(CompactSpace (sp47)) :=
  have _h1120 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1121 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact35 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact515 : ¬(LocallyCompactSpace (sp47)) :=
  have _h1124 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1125 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic45 _ _ _ fact31 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact516 : ¬(PrespectralSpace (sp47)) :=
  have _h1128 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1129 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact23 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact517 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h1132 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1133 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic43 _ _ _ _ _ Shared03.fact474 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact518 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h1136 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1137 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact40 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact519 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1140 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1141 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact22 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact520 : ¬(Finite (sp47)) :=
  have _h1144 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1145 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact45 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact521 : ¬(Countable (sp47)) :=
  have _h1148 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1149 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ fact48 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact522 : ¬(FirstCountableTopology (sp47)) :=
  have _h1152 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic44 _ _ fact51 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact523 : ¬(SecondCountableTopology (sp47)) :=
  have _h1155 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic44 _ _ fact53 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact524 : BaireSpace (sp47) :=
  have _h1158 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1159 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic48 _ _ _ _ _ _ _ fact426 Shared03.fact479 Shared03.fact570 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact525 : T0Space (sp47) :=
  propLogic9 _ _ _ fact19 Shared03.fact502 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact526 : TopologyByExample.TDSpace (sp52) :=
  propLogic10 _ _ _ fact14 Shared03.fact453 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact527 : T1Space (sp52) :=
  propLogic10 _ _ _ fact8 Shared03.fact398 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact528 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1168 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1169 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic58 _ _ _ Shared03.fact441 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact529 : ¬(T2Space (sp52)) :=
  have _h1172 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1173 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact459 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact530 : TopologyByExample.DSpace (sp52) :=
  propLogic10 _ _ _ fact85 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact531 : TopologyByExample.SoberSpace (sp52) :=
  propLogic10 _ _ _ fact28 Shared02.fact48 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact532 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic4 _ _ fact531 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact533 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h1182 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1183 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact401 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact534 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h1186 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1187 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic60 _ _ _ _ _ Shared03.fact446 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact535 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h1190 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1191 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact406 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact536 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h1194 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1195 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact405 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact537 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  have _h1198 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1199 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic59 _ _ _ fact32 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact538 : ¬(CompactSpace (sp52)) :=
  have _h1202 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1203 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic59 _ _ _ fact35 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact539 : ¬(LocallyCompactSpace (sp52)) :=
  have _h1206 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1207 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic99 _ _ _ fact31 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact540 : ¬(PrespectralSpace (sp52)) :=
  have _h1210 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1211 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic59 _ _ _ fact23 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact541 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1214 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1215 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic85 _ _ _ _ _ Shared03.fact415 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact542 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1218 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1219 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact444 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact543 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1222 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1223 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact399 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact544 : ¬(Finite (sp52)) :=
  have _h1226 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1227 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact434 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact545 : ¬(Countable (sp52)) :=
  have _h1230 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1231 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact429 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact546 : ¬(FirstCountableTopology (sp52)) :=
  have _h1234 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic44 _ _ fact51 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact547 : ¬(SecondCountableTopology (sp52)) :=
  have _h1237 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic44 _ _ fact53 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact548 : BaireSpace (sp52) :=
  have _h1240 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1241 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic61 _ _ _ _ _ _ _ fact426 Shared03.fact426 Shared02.fact49 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact549 : T0Space (sp52) :=
  propLogic10 _ _ _ fact19 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact550 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic33 _ _ fact181 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact551 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic33 _ _ fact187 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact552 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact551 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact553 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic33 _ _ fact198 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact554 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact553 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact555 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic35 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact556 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h1260 : Nonempty (sp20) := condition183
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp20)))
private theorem fact557 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic44 _ _ fact556 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact558 : ¬(T2Space (sp1)) :=
  propLogic21 _ _ _ fact555 fact557 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact559 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic33 _ _ fact188 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact560 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic33 _ _ fact189 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact561 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic44 _ _ fact190 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact562 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact191 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact563 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic33 _ _ fact192 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact564 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic33 _ _ fact193 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact565 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic33 _ _ fact194 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact566 : CompactSpace (sp1) :=
  propLogic34 _ _ fact195 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact567 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic33 _ _ fact196 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact568 : ¬(PrespectralSpace (sp1)) :=
  propLogic33 _ _ fact197 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact569 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic33 _ _ fact199 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact570 : LocallyPathConnectedSpace (sp1) :=
  propLogic35 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp9)))
private theorem fact571 : LocallyConnectedSpace (sp1) :=
  propLogic5 _ _ fact570 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact572 : CountablyCompactSpace (sp9) :=
  propLogic35 _ («conditional_rule.open-extension-countably-compact» (X := (sp20)))
private theorem fact573 : CountablyCompactSpace (sp1) :=
  propLogic34 _ _ fact572 («conditional_rule.closed-extension-countably-compact» (X := (sp9)))
private theorem fact574 : ¬(FirstCountableTopology (sp1)) :=
  propLogic33 _ _ fact203 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact575 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic19 _ _ _ fact573 fact574 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact576 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic19 _ _ _ fact571 fact575 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact577 : ¬(Finite (sp1)) :=
  propLogic33 _ _ fact201 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact578 : ¬(Countable (sp1)) :=
  propLogic33 _ _ fact202 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact579 : ¬(SecondCountableTopology (sp1)) :=
  propLogic33 _ _ fact204 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact580 : BaireSpace (sp1) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact581 : T0Space (sp1) :=
  propLogic34 _ _ fact206 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact582 : TopologyByExample.TDSpace (sp25) :=
  propLogic6 _ _ fact526 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition583 : Nonempty (sp52) := by
  have h1314 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h1314
  have h1315 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1315
  have h1313 : Nonempty (sp52) := inferInstance
  exact h1313
private theorem fact584 : ¬(T1Space (sp25)) :=
  have _h1316 : Nonempty (sp52) := condition583
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact585 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1319 : Nonempty (sp52) := condition583
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact586 : ¬(T2Space (sp25)) :=
  have _h1322 : Nonempty (sp52) := condition583
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact587 : TopologyByExample.DSpace (sp25) :=
  propLogic6 _ _ fact530 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact588 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic6 _ _ fact532 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact589 : TopologyByExample.SoberSpace (sp25) :=
  propLogic6 _ _ fact531 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact590 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic30 _ _ fact533 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact591 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic30 _ _ fact534 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact592 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic30 _ _ fact535 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact593 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic30 _ _ fact536 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact594 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic30 _ _ fact537 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact595 : CompactSpace (sp25) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact596 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic30 _ _ fact539 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact597 : ¬(PrespectralSpace (sp25)) :=
  propLogic30 _ _ fact540 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact598 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic30 _ _ fact541 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact599 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic30 _ _ fact542 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact600 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1351 : Nonempty (sp52) := condition583
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact601 : ¬(Finite (sp25)) :=
  propLogic30 _ _ fact544 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact602 : ¬(Countable (sp25)) :=
  propLogic30 _ _ fact545 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact603 : ¬(FirstCountableTopology (sp25)) :=
  propLogic30 _ _ fact546 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact604 : ¬(SecondCountableTopology (sp25)) :=
  propLogic30 _ _ fact547 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact605 : BaireSpace (sp25) :=
  propLogic6 _ _ fact548 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact606 : T0Space (sp25) :=
  propLogic6 _ _ fact549 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact607 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic30 _ _ fact207 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact608 : ¬(T1Space (sp30)) :=
  have _h1368 : Nonempty (sp56) := condition305
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact609 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1371 : Nonempty (sp56) := condition305
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact610 : ¬(T2Space (sp30)) :=
  have _h1374 : Nonempty (sp56) := condition305
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact611 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic30 _ _ fact211 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact612 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic30 _ _ fact212 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact613 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic30 _ _ fact213 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact614 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic76 _ _ fact214 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact615 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic77 _ _ _ fact215 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact616 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic30 _ _ fact216 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact617 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic30 _ _ fact217 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact618 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic30 _ _ fact218 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact619 : ¬(CompactSpace (sp30)) :=
  propLogic30 _ _ fact219 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact620 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic30 _ _ fact220 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact621 : ¬(PrespectralSpace (sp30)) :=
  propLogic30 _ _ fact221 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact622 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic6 _ _ fact223 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact623 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic30 _ _ fact224 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact624 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1403 : Nonempty (sp56) := condition305
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact625 : ¬(Finite (sp30)) :=
  propLogic30 _ _ fact226 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact626 : ¬(Countable (sp30)) :=
  propLogic30 _ _ fact227 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact627 : ¬(FirstCountableTopology (sp30)) :=
  propLogic30 _ _ fact228 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact628 : ¬(SecondCountableTopology (sp30)) :=
  propLogic30 _ _ fact229 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact629 : BaireSpace (sp30) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact630 : T0Space (sp30) :=
  propLogic6 _ _ fact231 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact631 : TopologyByExample.TDSpace (sp43) :=
  propLogic72 _ _ _ fact14 Shared03.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact632 : ¬(T1Space (sp43)) :=
  propLogic55 _ _ _ Shared03.fact170 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact633 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact167 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact634 : ¬(T2Space (sp43)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact635 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact161 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact636 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact166 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact637 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact638 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic59 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact639 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact162 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact640 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic59 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact641 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic59 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact642 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic59 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact643 : ¬(CompactSpace (sp43)) :=
  propLogic59 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact644 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic59 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact645 : ¬(PrespectralSpace (sp43)) :=
  propLogic59 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact646 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic72 _ _ _ fact222 Shared03.fact148 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact647 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic59 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact648 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic55 _ _ _ Shared03.fact172 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact649 : ¬(Finite (sp43)) :=
  propLogic55 _ _ _ Shared03.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact650 : ¬(Countable (sp43)) :=
  propLogic55 _ _ _ Shared03.fact160 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact651 : ¬(FirstCountableTopology (sp43)) :=
  propLogic59 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact652 : ¬(SecondCountableTopology (sp43)) :=
  propLogic55 _ _ _ Shared03.fact155 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact653 : BaireSpace (sp43) :=
  propLogic72 _ _ _ fact426 Shared03.fact145 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact654 : T0Space (sp43) :=
  propLogic72 _ _ _ fact19 Shared03.fact165 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact655 : TopologyByExample.TDSpace (sp39) :=
  propLogic69 _ _ _ fact14 Shared01.fact539 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact656 : ¬(T1Space (sp39)) :=
  propLogic51 _ _ _ Shared01.fact541 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact657 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic51 _ _ _ Shared01.fact534 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact658 : ¬(T2Space (sp39)) :=
  propLogic51 _ _ _ Shared01.fact542 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact659 : TopologyByExample.DSpace (sp39) :=
  propLogic69 _ _ _ fact85 Shared01.fact530 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact660 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic51 _ _ _ Shared01.fact543 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact661 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic51 _ _ _ Shared01.fact538 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact662 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic46 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact663 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic46 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact664 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic46 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact665 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic46 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact666 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact667 : ¬(CompactSpace (sp39)) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact668 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact669 : ¬(PrespectralSpace (sp39)) :=
  propLogic46 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact670 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic69 _ _ _ fact222 Shared01.fact526 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact671 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic46 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact672 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic46 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact673 : ¬(Finite (sp39)) :=
  propLogic46 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact674 : ¬(Countable (sp39)) :=
  propLogic46 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact675 : ¬(FirstCountableTopology (sp39)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact676 : ¬(SecondCountableTopology (sp39)) :=
  propLogic46 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact677 : BaireSpace (sp39) :=
  propLogic69 _ _ _ fact426 Shared01.fact524 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact678 : T0Space (sp39) :=
  propLogic69 _ _ _ fact19 Shared01.fact540 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact679 : TopologyByExample.TDSpace (sp63) :=
  propLogic72 _ _ _ fact14 Shared03.fact550 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact680 : T1Space (sp63) :=
  propLogic72 _ _ _ fact8 Shared03.fact518 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact681 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic55 _ _ _ Shared03.fact547 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact682 : ¬(T2Space (sp63)) :=
  propLogic55 _ _ _ Shared03.fact560 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact683 : TopologyByExample.DSpace (sp63) :=
  propLogic72 _ _ _ fact85 Shared03.fact519 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact684 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic55 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact685 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic55 _ _ _ Shared03.fact521 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact686 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic55 _ _ _ Shared03.fact515 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact687 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic55 _ _ _ Shared03.fact551 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact688 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic55 _ _ _ Shared03.fact523 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact689 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic55 _ _ _ Shared03.fact522 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact690 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic59 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact691 : ¬(CompactSpace (sp63)) :=
  propLogic59 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact692 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic59 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact693 : ¬(PrespectralSpace (sp63)) :=
  propLogic59 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact694 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic72 _ _ _ fact222 Shared01.fact283 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact695 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic59 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact696 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic55 _ _ _ Shared03.fact564 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact697 : ¬(Finite (sp63)) :=
  propLogic55 _ _ _ Shared03.fact544 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact698 : ¬(Countable (sp63)) :=
  propLogic55 _ _ _ Shared03.fact540 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact699 : ¬(FirstCountableTopology (sp63)) :=
  propLogic55 _ _ _ Shared03.fact514 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact700 : ¬(SecondCountableTopology (sp63)) :=
  propLogic55 _ _ _ Shared03.fact543 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact701 : BaireSpace (sp63) :=
  propLogic72 _ _ _ fact426 Shared03.fact566 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact702 : T0Space (sp63) :=
  propLogic72 _ _ _ fact19 Shared03.fact556 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact703 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic51 _ _ _ Shared03.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact704 : ¬(T1Space (sp58)) :=
  propLogic51 _ _ _ Shared03.fact695 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact705 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic51 _ _ _ Shared03.fact689 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact706 : ¬(T2Space (sp58)) :=
  propLogic51 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact707 : TopologyByExample.DSpace (sp58) :=
  propLogic69 _ _ _ fact85 Shared03.fact686 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact708 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic69 _ _ _ fact482 Shared03.fact679 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact709 : TopologyByExample.SoberSpace (sp58) :=
  propLogic69 _ _ _ fact28 Shared03.fact678 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact710 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic46 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact711 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic46 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact712 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic46 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact713 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic46 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact714 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact715 : ¬(CompactSpace (sp58)) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact716 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic46 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact717 : ¬(PrespectralSpace (sp58)) :=
  propLogic46 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact718 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic69 _ _ _ fact222 Shared01.fact900 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic46 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact720 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic46 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact721 : ¬(Finite (sp58)) :=
  propLogic46 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact722 : ¬(Countable (sp58)) :=
  propLogic46 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact723 : ¬(FirstCountableTopology (sp58)) :=
  propLogic46 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact724 : ¬(SecondCountableTopology (sp58)) :=
  propLogic46 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact725 : BaireSpace (sp58) :=
  propLogic69 _ _ _ fact426 Shared01.fact899 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact726 : T0Space (sp58) :=
  propLogic69 _ _ _ fact19 Shared03.fact685 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact727 : TopologyByExample.TDSpace (sp59) :=
  propLogic34 _ _ fact14 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact728 : ¬(T1Space (sp59)) :=
  have _h1612 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact729 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1615 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact730 : ¬(T2Space (sp59)) :=
  have _h1618 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact731 : TopologyByExample.DSpace (sp59) :=
  propLogic34 _ _ fact85 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact732 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic34 _ _ fact482 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact733 : TopologyByExample.SoberSpace (sp59) :=
  propLogic34 _ _ fact28 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact734 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic44 _ _ fact12 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.MisraE0)))
private theorem fact735 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic97 _ _ _ fact15 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact736 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic33 _ _ fact24 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact737 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic33 _ _ fact26 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact738 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic33 _ _ fact32 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact739 : ¬(CompactSpace (sp59)) :=
  propLogic33 _ _ fact35 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact740 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic33 _ _ fact31 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact741 : ¬(PrespectralSpace (sp59)) :=
  propLogic33 _ _ fact23 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact742 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic34 _ _ fact222 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact743 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic33 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact744 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1647 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact745 : ¬(Finite (sp59)) :=
  propLogic33 _ _ fact45 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact746 : ¬(Countable (sp59)) :=
  propLogic33 _ _ fact48 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact747 : ¬(FirstCountableTopology (sp59)) :=
  propLogic33 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact748 : ¬(SecondCountableTopology (sp59)) :=
  propLogic33 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact749 : BaireSpace (sp59) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact750 : T0Space (sp59) :=
  propLogic34 _ _ fact19 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact751 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic33 _ _ fact304 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact752 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic33 _ _ fact309 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact753 : ¬(T1Space (sp11)) :=
  propLogic1 _ _ fact752 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp11)))
private theorem fact754 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic33 _ _ fact310 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact755 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic3 _ _ fact754 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact756 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic35 _ («conditional_rule.closed-extension-path-connected» (X := (sp31)))
private theorem fact757 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp31)) :=
  have _h1676 : Nonempty (sp56) := condition305
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp56)))
private theorem fact758 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic44 _ _ fact757 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp31)))
private theorem fact759 : ¬(T2Space (sp11)) :=
  propLogic21 _ _ _ fact756 fact758 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact760 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic33 _ _ fact311 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact761 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic44 _ _ fact312 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact762 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic97 _ _ _ fact313 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact763 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic33 _ _ fact314 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact764 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic33 _ _ fact315 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact765 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic33 _ _ fact316 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact766 : CompactSpace (sp11) :=
  propLogic34 _ _ fact317 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact767 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic33 _ _ fact318 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact768 : ¬(PrespectralSpace (sp11)) :=
  propLogic33 _ _ fact319 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact769 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic34 _ _ fact320 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic33 _ _ fact321 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact771 : LocallyPathConnectedSpace (sp11) :=
  propLogic35 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp31)))
private theorem fact772 : LocallyConnectedSpace (sp11) :=
  propLogic5 _ _ fact771 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp11)))
private theorem fact773 : CountablyCompactSpace (sp31) :=
  propLogic35 _ («conditional_rule.open-extension-countably-compact» (X := (sp56)))
private theorem fact774 : CountablyCompactSpace (sp11) :=
  propLogic34 _ _ fact773 («conditional_rule.closed-extension-countably-compact» (X := (sp31)))
private theorem fact775 : ¬(FirstCountableTopology (sp11)) :=
  propLogic33 _ _ fact325 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact776 : ¬(PerfectlyNormalSpace (sp11)) :=
  propLogic19 _ _ _ fact774 fact775 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp11)))
private theorem fact777 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic19 _ _ _ fact772 fact776 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp11)))
private theorem fact778 : ¬(Finite (sp11)) :=
  propLogic33 _ _ fact323 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact779 : ¬(Countable (sp11)) :=
  propLogic33 _ _ fact324 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact780 : ¬(SecondCountableTopology (sp11)) :=
  propLogic33 _ _ fact326 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact781 : BaireSpace (sp11) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact782 : T0Space (sp11) :=
  propLogic34 _ _ fact328 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact783 : TopologyByExample.TDSpace (sp41) :=
  propLogic6 _ _ fact679 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition784 : Nonempty (sp63) := by
  have h1730 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h1730
  have h1729 : Nonempty (sp63) := inferInstance
  exact h1729
private theorem fact785 : ¬(T1Space (sp41)) :=
  have _h1731 : Nonempty (sp63) := condition784
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1734 : Nonempty (sp63) := condition784
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact787 : ¬(T2Space (sp41)) :=
  have _h1737 : Nonempty (sp63) := condition784
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact788 : TopologyByExample.DSpace (sp41) :=
  propLogic6 _ _ fact683 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic30 _ _ fact684 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic30 _ _ fact685 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact791 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic30 _ _ fact686 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic30 _ _ fact687 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic30 _ _ fact688 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic30 _ _ fact689 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact795 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic30 _ _ fact690 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact796 : CompactSpace (sp41) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact797 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic30 _ _ fact692 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact798 : ¬(PrespectralSpace (sp41)) :=
  propLogic30 _ _ fact693 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact799 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact694 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic30 _ _ fact695 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1766 : Nonempty (sp63) := condition784
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact802 : ¬(Finite (sp41)) :=
  propLogic30 _ _ fact697 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact803 : ¬(Countable (sp41)) :=
  propLogic30 _ _ fact698 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact804 : ¬(FirstCountableTopology (sp41)) :=
  propLogic30 _ _ fact699 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact805 : ¬(SecondCountableTopology (sp41)) :=
  propLogic30 _ _ fact700 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact806 : BaireSpace (sp41) :=
  propLogic6 _ _ fact701 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact807 : T0Space (sp41) :=
  propLogic6 _ _ fact702 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact808 : TopologyByExample.TDSpace (sp61) :=
  propLogic6 _ _ fact14 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact809 : ¬(T1Space (sp61)) :=
  have _h1783 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1786 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact811 : ¬(T2Space (sp61)) :=
  have _h1789 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact812 : TopologyByExample.DSpace (sp61) :=
  propLogic6 _ _ fact85 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact813 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic6 _ _ fact482 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact814 : TopologyByExample.SoberSpace (sp61) :=
  propLogic6 _ _ fact28 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact815 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic30 _ _ fact12 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact816 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic30 _ _ fact15 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic30 _ _ fact24 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic30 _ _ fact26 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact819 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic30 _ _ fact32 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact820 : CompactSpace (sp61) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact821 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic30 _ _ fact31 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact822 : ¬(PrespectralSpace (sp61)) :=
  propLogic30 _ _ fact23 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact823 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic6 _ _ fact222 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic30 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1818 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact826 : ¬(Finite (sp61)) :=
  propLogic30 _ _ fact45 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact827 : ¬(Countable (sp61)) :=
  propLogic30 _ _ fact48 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact828 : ¬(FirstCountableTopology (sp61)) :=
  propLogic30 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact829 : ¬(SecondCountableTopology (sp61)) :=
  propLogic30 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact830 : BaireSpace (sp61) :=
  propLogic6 _ _ fact426 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact831 : T0Space (sp61) :=
  propLogic6 _ _ fact19 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact832 : TopologyByExample.TDSpace (sp53) :=
  propLogic72 _ _ _ Shared01.fact445 Shared01.fact516 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact833 : T1Space (sp53) :=
  propLogic72 _ _ _ Shared01.fact441 Shared01.fact506 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact834 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic55 _ _ _ Shared01.fact512 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact835 : ¬(T2Space (sp53)) :=
  propLogic55 _ _ _ Shared01.fact519 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact836 : TopologyByExample.DSpace (sp53) :=
  propLogic72 _ _ _ Shared01.fact442 Shared01.fact507 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact837 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic72 _ _ _ Shared01.fact448 Shared01.fact520 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact838 : TopologyByExample.SoberSpace (sp53) :=
  propLogic72 _ _ _ Shared01.fact438 Shared01.fact515 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact839 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic59 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact840 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic59 _ _ _ Shared01.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact841 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic59 _ _ _ Shared01.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact842 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic59 _ _ _ Shared01.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact843 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic59 _ _ _ Shared01.fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact844 : ¬(CompactSpace (sp53)) :=
  propLogic59 _ _ _ Shared01.fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact845 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic59 _ _ _ Shared01.fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact846 : ¬(PrespectralSpace (sp53)) :=
  propLogic59 _ _ _ Shared01.fact437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact847 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic72 _ _ _ Shared01.fact434 Shared01.fact496 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact848 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic59 _ _ _ Shared01.fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact849 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic55 _ _ _ Shared01.fact521 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact850 : ¬(Finite (sp53)) :=
  propLogic59 _ _ _ Shared01.fact443 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact851 : Countable (sp53) :=
  propLogic72 _ _ _ Shared01.fact440 Shared01.fact505 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact852 : ¬(FirstCountableTopology (sp53)) :=
  propLogic55 _ _ _ Shared01.fact511 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact853 : ¬(SecondCountableTopology (sp53)) :=
  propLogic55 _ _ _ Shared01.fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact854 : BaireSpace (sp53) :=
  propLogic72 _ _ _ Shared01.fact430 Shared01.fact494 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact855 : T0Space (sp53) :=
  propLogic72 _ _ _ Shared01.fact447 Shared01.fact518 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact856 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
private theorem fact857 : T2Space TopologyByExample.MichaelLine :=
  propLogic5 _ _ fact856 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
private theorem fact858 : T1Space TopologyByExample.MichaelLine :=
  propLogic5 _ _ fact857 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
private theorem fact859 : TopologyByExample.TDSpace TopologyByExample.MichaelLine :=
  propLogic5 _ _ fact858 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MichaelLine)))
private theorem fact860 : TopologyByExample.KCSpace TopologyByExample.MichaelLine :=
  propLogic5 _ _ fact857 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MichaelLine)))
private theorem fact861 : TopologyByExample.DSpace TopologyByExample.MichaelLine :=
  propLogic5 _ _ fact858 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact862 : TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine :=
  propLogic4 _ _ fact860 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MichaelLine)))
private theorem fact863 : TopologyByExample.SoberSpace TopologyByExample.MichaelLine :=
  propLogic5 _ _ fact857 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MichaelLine)))
private theorem fact864 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
private theorem fact865 : ¬(LocallyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact864 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact866 : ¬(AlexandrovDiscrete TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact867 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine) :=
  propLogic7 _ _ _ fact859 fact866 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MichaelLine)))
private theorem fact868 : ¬(TopologyByExample.CSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact869 : ¬(TopologyByExample.BSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact868 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact870 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine) :=
  propLogic17 _ _ _ fact863 fact865 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact871 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact864 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact872 : ¬(PrespectralSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact873 : TopologyByExample.CoherentSpace TopologyByExample.MichaelLine :=
  propLogic5 _ _ fact860 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MichaelLine)))
private theorem fact874 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact871 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact875 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
private theorem fact876 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MichaelLine) := TopologyByExample.HomeoGroups.michaelLine_not_compactOpenHomeoGroup
private theorem fact877 : ¬(Finite TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact876 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.MichaelLine)))
private theorem fact878 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
private theorem fact879 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact878 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
private theorem fact880 : ¬(Countable TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact879 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact881 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
private theorem fact882 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact879 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact883 : BaireSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instBaireSpace
private theorem fact884 : T0Space TopologyByExample.MichaelLine :=
  propLogic5 _ _ fact858 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
private theorem fact885 : TopologyByExample.TDSpace (sp50) :=
  propLogic10 _ _ _ Shared01.fact445 Shared03.fact453 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact886 : T1Space (sp50) :=
  propLogic10 _ _ _ Shared01.fact441 Shared03.fact398 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition887 : Nonempty TopologyByExample.MetricFan := by
  have h1929 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h1929
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1930 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1931 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic58 _ _ _ Shared03.fact441 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact889 : ¬(T2Space (sp50)) :=
  have _h1934 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1935 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact459 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact890 : TopologyByExample.DSpace (sp50) :=
  propLogic10 _ _ _ Shared01.fact442 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact891 : TopologyByExample.SoberSpace (sp50) :=
  propLogic10 _ _ _ Shared01.fact438 Shared02.fact48 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact892 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic4 _ _ fact891 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact893 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h1944 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1945 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact401 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact894 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h1948 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1949 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic60 _ _ _ _ _ Shared03.fact446 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact895 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h1952 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1953 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact406 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact896 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h1956 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1957 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact405 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact897 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h1960 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1961 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic59 _ _ _ Shared01.fact439 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact898 : ¬(CompactSpace (sp50)) :=
  have _h1964 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1965 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic59 _ _ _ Shared01.fact436 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact899 : ¬(LocallyCompactSpace (sp50)) :=
  have _h1968 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1969 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic99 _ _ _ Shared01.fact424 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact900 : ¬(PrespectralSpace (sp50)) :=
  have _h1972 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1973 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic59 _ _ _ Shared01.fact437 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact901 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h1976 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1977 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic85 _ _ _ _ _ Shared03.fact415 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact902 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h1980 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1981 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact444 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact903 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1984 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1985 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact399 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact904 : ¬(Finite (sp50)) :=
  have _h1988 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1989 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact434 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact905 : ¬(Countable (sp50)) :=
  have _h1992 : Nonempty TopologyByExample.MetricFan := condition887
  have _h1993 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact429 («conditional_rule.product-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact906 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic5 _ _ Shared01.fact431 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact907 : FirstCountableTopology (sp50) :=
  propLogic10 _ _ _ fact906 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact908 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic20 _ _ _ Shared01.fact440 fact906 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact909 : SecondCountableTopology (sp50) :=
  propLogic10 _ _ _ fact908 Shared03.fact438 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact910 : BaireSpace (sp50) :=
  have _h2004 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2005 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic61 _ _ _ _ _ _ _ Shared01.fact430 Shared03.fact426 Shared02.fact49 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact911 : T0Space (sp50) :=
  propLogic10 _ _ _ Shared01.fact447 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact912 : TopologyByExample.TDSpace (sp22) :=
  propLogic6 _ _ fact885 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition913 : Nonempty (sp50) := by
  have h2013 : Nonempty TopologyByExample.MetricFan := condition887
  let : Nonempty TopologyByExample.MetricFan := h2013
  have h2014 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2014
  have h2012 : Nonempty (sp50) := inferInstance
  exact h2012
private theorem fact914 : ¬(T1Space (sp22)) :=
  have _h2015 : Nonempty (sp50) := condition913
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact915 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2018 : Nonempty (sp50) := condition913
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact916 : ¬(T2Space (sp22)) :=
  have _h2021 : Nonempty (sp50) := condition913
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact917 : TopologyByExample.DSpace (sp22) :=
  propLogic6 _ _ fact890 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact918 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic6 _ _ fact892 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact919 : TopologyByExample.SoberSpace (sp22) :=
  propLogic6 _ _ fact891 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact920 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic30 _ _ fact893 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact921 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic30 _ _ fact894 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact922 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic30 _ _ fact895 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact923 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic30 _ _ fact896 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact924 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic30 _ _ fact897 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact925 : CompactSpace (sp22) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact926 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic30 _ _ fact899 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact927 : ¬(PrespectralSpace (sp22)) :=
  propLogic30 _ _ fact900 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact928 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic30 _ _ fact901 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact929 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic30 _ _ fact902 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact930 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2050 : Nonempty (sp50) := condition913
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact931 : ¬(Finite (sp22)) :=
  propLogic30 _ _ fact904 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact932 : ¬(Countable (sp22)) :=
  propLogic30 _ _ fact905 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact933 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact907 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact934 : SecondCountableTopology (sp22) :=
  propLogic6 _ _ fact909 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact935 : BaireSpace (sp22) :=
  propLogic6 _ _ fact910 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact936 : T0Space (sp22) :=
  propLogic6 _ _ fact911 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact937 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic70 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact938 : ¬(T1Space (sp3)) :=
  propLogic70 _ _ _ Shared03.fact603 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact939 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic70 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact940 : ¬(T2Space (sp3)) :=
  propLogic70 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact941 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic55 _ _ _ Shared02.fact724 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact942 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic71 _ _ _ fact941 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic55 _ _ _ Shared02.fact742 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact944 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic71 _ _ _ fact943 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact945 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic55 _ _ _ Shared02.fact735 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact946 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic71 _ _ _ fact945 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact947 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic70 _ _ _ Shared03.fact366 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition948 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2089 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2089
private theorem fact949 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h2090 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition948
  have _h2091 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic60 _ _ _ _ _ Shared03.fact446 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact950 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic55 _ _ _ fact949 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic71 _ _ _ fact950 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h2098 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition948
  have _h2099 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact406 («conditional_rule.product-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact953 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic55 _ _ _ fact952 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic71 _ _ _ fact953 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h2106 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition948
  have _h2107 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact405 («conditional_rule.product-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact956 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic55 _ _ _ fact955 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact957 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic71 _ _ _ fact956 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact958 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic10 _ _ _ Shared03.fact243 Shared03.fact427 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact959 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact211 fact958 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact960 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic73 _ _ _ Shared03.fact69 fact959 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact961 : ¬(CompactSpace (sp16)) :=
  propLogic59 _ _ _ Shared03.fact207 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact962 : ¬(CompactSpace (sp3)) :=
  propLogic71 _ _ _ fact961 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact963 : LocallyCompactSpace (sp42) :=
  propLogic10 _ _ _ Shared03.fact242 Shared03.fact426 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact964 : LocallyCompactSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact210 fact963 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact965 : LocallyCompactSpace (sp3) :=
  propLogic73 _ _ _ Shared03.fact68 fact964 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact966 : PrespectralSpace (sp42) :=
  propLogic10 _ _ _ Shared03.fact241 Shared03.fact422 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact967 : PrespectralSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact208 fact966 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact968 : PrespectralSpace (sp3) :=
  propLogic73 _ _ _ Shared03.fact378 fact967 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact969 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic55 _ _ _ Shared02.fact722 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact970 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic71 _ _ _ fact969 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact971 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic59 _ _ _ Shared03.fact220 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact972 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic71 _ _ _ fact971 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic70 _ _ _ Shared03.fact609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact974 : ¬(Finite (sp3)) :=
  propLogic70 _ _ _ Shared03.fact595 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact975 : ¬(Countable (sp42)) :=
  have _h2148 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition948
  have _h2149 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact429 («conditional_rule.product-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact976 : ¬(Countable (sp16)) :=
  propLogic55 _ _ _ fact975 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact977 : ¬(Countable (sp3)) :=
  propLogic71 _ _ _ fact976 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact978 : FirstCountableTopology (sp16) :=
  propLogic72 _ _ _ Shared03.fact215 Shared02.fact727 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact979 : FirstCountableTopology (sp3) :=
  propLogic73 _ _ _ Shared03.fact385 fact978 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact980 : SecondCountableTopology (sp16) :=
  propLogic72 _ _ _ Shared03.fact225 Shared02.fact731 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact981 : SecondCountableTopology (sp3) :=
  propLogic73 _ _ _ Shared03.fact384 fact980 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact982 : BaireSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact201 Shared02.fact721 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact983 : BaireSpace (sp3) :=
  propLogic73 _ _ _ Shared02.fact432 fact982 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact984 : T0Space (sp16) :=
  propLogic72 _ _ _ Shared03.fact228 Shared02.fact738 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact985 : T0Space (sp3) :=
  propLogic73 _ _ _ Shared03.fact129 fact984 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp16)))
private theorem fact986 : TopologyByExample.TDSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact229 Shared02.fact737 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact987 : ¬(T1Space (sp16)) :=
  propLogic59 _ _ _ Shared03.fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact988 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic59 _ _ _ Shared03.fact219 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact989 : ¬(T2Space (sp16)) :=
  propLogic59 _ _ _ Shared03.fact232 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h2179 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition948
  have _h2180 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact401 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact991 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic55 _ _ _ fact990 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact992 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic59 _ _ _ Shared03.fact218 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact993 : ¬(Finite (sp16)) :=
  propLogic59 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact994 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic59 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact995 : ¬(T1Space (sp15)) :=
  propLogic59 _ _ _ Shared03.fact603 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact996 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic59 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact997 : ¬(T2Space (sp15)) :=
  propLogic59 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact998 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact724 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact999 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact742 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1000 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact735 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1001 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic59 _ _ _ Shared03.fact366 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1002 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic55 _ _ _ fact949 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1003 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic55 _ _ _ fact952 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1004 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic55 _ _ _ fact955 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1005 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic72 _ _ _ Shared03.fact69 fact958 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1006 : CompactSpace (sp42) :=
  propLogic10 _ _ _ Shared03.fact240 Shared03.fact418 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1007 : CompactSpace (sp15) :=
  propLogic72 _ _ _ Shared03.fact54 fact1006 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1008 : LocallyCompactSpace (sp15) :=
  propLogic72 _ _ _ Shared03.fact68 fact963 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1009 : PrespectralSpace (sp15) :=
  propLogic72 _ _ _ Shared03.fact378 fact966 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1010 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic55 _ _ _ Shared02.fact722 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1011 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h2223 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition948
  have _h2224 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact444 («conditional_rule.product-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1012 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic55 _ _ _ fact1011 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1013 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic59 _ _ _ Shared03.fact609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1014 : ¬(Finite (sp15)) :=
  propLogic59 _ _ _ Shared03.fact595 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1015 : ¬(Countable (sp15)) :=
  propLogic55 _ _ _ fact975 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1016 : FirstCountableTopology (sp15) :=
  propLogic72 _ _ _ Shared03.fact385 Shared02.fact727 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1017 : SecondCountableTopology (sp15) :=
  propLogic72 _ _ _ Shared03.fact384 Shared02.fact731 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1018 : BaireSpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact432 Shared02.fact721 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1019 : T0Space (sp15) :=
  propLogic72 _ _ _ Shared03.fact129 Shared02.fact738 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact1020 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h2242 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition948
  have _h2243 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact399 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1021 : ¬(Finite (sp42)) :=
  have _h2246 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition948
  have _h2247 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic55 _ _ _ Shared03.fact434 («conditional_rule.product-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1022 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic55 _ _ _ Shared03.fact124 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1023 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic55 _ _ _ fact1022 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1024 : ¬(T1Space (sp18)) :=
  propLogic59 _ _ _ Shared03.fact255 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : ¬(T1Space (sp5)) :=
  propLogic55 _ _ _ fact1024 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1026 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic59 _ _ _ Shared03.fact248 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic55 _ _ _ fact1026 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1028 : ¬(T2Space (sp18)) :=
  propLogic59 _ _ _ Shared03.fact256 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : ¬(T2Space (sp5)) :=
  propLogic55 _ _ _ fact1028 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1030 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic59 _ _ _ Shared03.fact245 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic55 _ _ _ fact1030 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1032 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic59 _ _ _ Shared03.fact252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic55 _ _ _ fact1032 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1034 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic59 _ _ _ Shared03.fact253 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1035 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic55 _ _ _ fact1034 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1036 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic59 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1037 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1038 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1039 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1040 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1041 : ¬(CompactSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1042 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1043 : ¬(PrespectralSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1044 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic55 _ _ _ Shared03.fact49 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1045 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic55 _ _ _ fact1044 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1046 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1047 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic59 _ _ _ Shared03.fact258 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1048 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic55 _ _ _ fact1047 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1049 : ¬(Finite (sp5)) :=
  propLogic59 _ _ _ Shared01.fact443 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1050 : Countable (sp18) :=
  propLogic72 _ _ _ Shared03.fact244 Shared03.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1051 : Countable (sp5) :=
  propLogic72 _ _ _ Shared01.fact440 fact1050 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1052 : FirstCountableTopology (sp18) :=
  propLogic72 _ _ _ Shared03.fact247 Shared03.fact597 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1053 : FirstCountableTopology (sp5) :=
  propLogic72 _ _ _ fact906 fact1052 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1054 : SecondCountableTopology (sp18) :=
  propLogic72 _ _ _ Shared03.fact250 Shared03.fact601 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1055 : SecondCountableTopology (sp5) :=
  propLogic72 _ _ _ fact908 fact1054 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1056 : BaireSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact236 Shared03.fact591 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1057 : BaireSpace (sp5) :=
  propLogic72 _ _ _ Shared01.fact430 fact1056 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1058 : T0Space (sp18) :=
  propLogic72 _ _ _ Shared03.fact251 Shared03.fact130 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1059 : T0Space (sp5) :=
  propLogic72 _ _ _ Shared01.fact447 fact1058 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp18)))
private theorem fact1060 : TopologyByExample.TDSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact445 Shared00.fact421 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1061 : ¬(T1Space (sp12)) :=
  propLogic71 _ _ _ Shared00.fact424 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1062 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact413 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1063 : ¬(T2Space (sp12)) :=
  propLogic71 _ _ _ Shared00.fact426 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1064 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact408 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1065 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1066 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact419 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1067 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic70 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1068 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1069 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1070 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1071 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1072 : ¬(CompactSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1073 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1074 : ¬(PrespectralSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1075 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact395 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1076 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic70 _ _ _ Shared01.fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1077 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic71 _ _ _ Shared00.fact435 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1078 : ¬(Finite (sp12)) :=
  propLogic70 _ _ _ Shared01.fact443 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1079 : Countable (sp12) :=
  propLogic73 _ _ _ Shared01.fact440 Shared00.fact406 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1080 : FirstCountableTopology (sp12) :=
  propLogic73 _ _ _ fact906 Shared00.fact410 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1081 : SecondCountableTopology (sp12) :=
  propLogic73 _ _ _ fact908 Shared00.fact417 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1082 : BaireSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact430 Shared00.fact392 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1083 : T0Space (sp12) :=
  propLogic73 _ _ _ Shared01.fact447 Shared00.fact422 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1084 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact124 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1085 : ¬(T1Space (sp23)) :=
  propLogic55 _ _ _ Shared03.fact604 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1086 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact599 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1087 : ¬(T2Space (sp23)) :=
  propLogic55 _ _ _ Shared03.fact606 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1088 : TopologyByExample.DSpace (sp23) :=
  propLogic72 _ _ _ Shared01.fact442 Shared03.fact594 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1089 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic72 _ _ _ Shared01.fact448 Shared03.fact607 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1090 : TopologyByExample.SoberSpace (sp23) :=
  propLogic72 _ _ _ Shared01.fact438 Shared03.fact602 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1091 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic59 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1092 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic59 _ _ _ Shared01.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1093 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic59 _ _ _ Shared01.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1094 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic59 _ _ _ Shared01.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1095 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic59 _ _ _ Shared01.fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1096 : ¬(CompactSpace (sp23)) :=
  propLogic59 _ _ _ Shared01.fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1097 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic59 _ _ _ Shared01.fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1098 : ¬(PrespectralSpace (sp23)) :=
  propLogic59 _ _ _ Shared01.fact437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1099 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact49 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1100 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic59 _ _ _ Shared01.fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1101 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact610 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1102 : ¬(Finite (sp23)) :=
  propLogic59 _ _ _ Shared01.fact443 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1103 : Countable (sp23) :=
  propLogic72 _ _ _ Shared01.fact440 Shared03.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1104 : FirstCountableTopology (sp23) :=
  propLogic72 _ _ _ fact906 Shared03.fact597 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : SecondCountableTopology (sp23) :=
  propLogic72 _ _ _ fact908 Shared03.fact601 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1106 : BaireSpace (sp23) :=
  propLogic72 _ _ _ Shared01.fact430 Shared03.fact591 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1107 : T0Space (sp23) :=
  propLogic72 _ _ _ Shared01.fact447 Shared03.fact130 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1108 : TopologyByExample.TDSpace (sp45) :=
  propLogic9 _ _ _ Shared01.fact445 Shared03.fact503 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1109 : ¬(T1Space (sp45)) :=
  have _h2424 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2425 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ Shared03.fact506 («conditional_rule.product-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1110 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2428 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2429 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic93 _ _ _ Shared00.fact208 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1111 : ¬(T2Space (sp45)) :=
  have _h2432 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2433 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ Shared00.fact215 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1112 : TopologyByExample.DSpace (sp45) :=
  propLogic9 _ _ _ Shared01.fact442 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1113 : TopologyByExample.SoberSpace (sp45) :=
  propLogic9 _ _ _ Shared01.fact438 Shared03.fact569 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1114 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic4 _ _ fact1113 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact1115 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h2442 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2443 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared01.fact425 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1116 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h2446 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2447 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic47 _ _ _ _ _ Shared01.fact446 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1117 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h2450 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2451 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared01.fact428 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1118 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h2454 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2455 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared01.fact427 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1119 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  have _h2458 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2459 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared01.fact439 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1120 : ¬(CompactSpace (sp45)) :=
  have _h2462 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2463 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared01.fact436 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1121 : ¬(LocallyCompactSpace (sp45)) :=
  have _h2466 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2467 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic45 _ _ _ Shared01.fact424 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1122 : ¬(PrespectralSpace (sp45)) :=
  have _h2470 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2471 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared01.fact437 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1123 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h2474 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2475 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic43 _ _ _ _ _ Shared03.fact474 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1124 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h2478 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2479 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared01.fact444 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1125 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2482 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2483 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic51 _ _ _ Shared00.fact218 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1126 : ¬(Finite (sp45)) :=
  have _h2486 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2487 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ Shared01.fact443 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1127 : Countable (sp45) :=
  propLogic9 _ _ _ Shared01.fact440 Shared03.fact482 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1128 : FirstCountableTopology (sp45) :=
  propLogic9 _ _ _ fact906 Shared03.fact490 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1129 : SecondCountableTopology (sp45) :=
  propLogic9 _ _ _ fact908 Shared03.fact499 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1130 : BaireSpace (sp45) :=
  have _h2496 : Nonempty TopologyByExample.MetricFan := condition887
  have _h2497 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic48 _ _ _ _ _ _ _ Shared01.fact430 Shared03.fact479 Shared03.fact570 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1131 : T0Space (sp45) :=
  propLogic9 _ _ _ Shared01.fact447 Shared03.fact502 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1132 : TopologyByExample.TDSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact445 Shared03.fact706 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1133 : T1Space (sp55) :=
  propLogic69 _ _ _ Shared01.fact441 Shared03.fact700 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1134 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic51 _ _ _ Shared01.fact1162 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1135 : ¬(T2Space (sp55)) :=
  propLogic51 _ _ _ Shared01.fact1165 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1136 : TopologyByExample.DSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact442 Shared01.fact1161 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1137 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact448 Shared01.fact1167 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1138 : TopologyByExample.SoberSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact438 Shared01.fact1164 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic46 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1140 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1142 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1143 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1144 : ¬(CompactSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1145 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1146 : ¬(PrespectralSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1147 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic51 _ _ _ Shared03.fact712 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1148 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic46 _ _ _ Shared01.fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1149 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic51 _ _ _ Shared01.fact1168 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1150 : ¬(Finite (sp55)) :=
  propLogic46 _ _ _ Shared01.fact443 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1151 : Countable (sp55) :=
  propLogic69 _ _ _ Shared01.fact440 Shared03.fact723 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1152 : FirstCountableTopology (sp55) :=
  propLogic69 _ _ _ fact906 Shared03.fact726 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1153 : SecondCountableTopology (sp55) :=
  propLogic69 _ _ _ fact908 Shared03.fact721 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1154 : BaireSpace (sp55) :=
  propLogic69 _ _ _ Shared01.fact430 Shared01.fact1159 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1155 : T0Space (sp55) :=
  propLogic69 _ _ _ Shared01.fact447 Shared03.fact736 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1156 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic30 _ _ fact1023 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1157 : Nonempty (sp5) := by
  have h2553 : Nonempty TopologyByExample.MetricFan := condition887
  let : Nonempty TopologyByExample.MetricFan := h2553
  have h2552 : Nonempty (sp5) := inferInstance
  exact h2552
private theorem fact1158 : ¬(T1Space (sp0)) :=
  have _h2554 : Nonempty (sp5) := condition1157
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact1159 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2557 : Nonempty (sp5) := condition1157
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact1160 : ¬(T2Space (sp0)) :=
  have _h2560 : Nonempty (sp5) := condition1157
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact1161 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic30 _ _ fact1031 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact1162 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic30 _ _ fact1033 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact1163 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic30 _ _ fact1035 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact1164 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic30 _ _ fact1036 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact1165 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic30 _ _ fact1037 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact1166 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic30 _ _ fact1038 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact1167 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic30 _ _ fact1039 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact1168 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic30 _ _ fact1040 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact1169 : CompactSpace (sp0) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact1170 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic30 _ _ fact1042 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact1171 : ¬(PrespectralSpace (sp0)) :=
  propLogic30 _ _ fact1043 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact1172 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic30 _ _ fact1045 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact1173 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic30 _ _ fact1046 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact1174 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2589 : Nonempty (sp5) := condition1157
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1175 : ¬(Finite (sp0)) :=
  propLogic30 _ _ fact1049 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact1176 : Countable (sp0) :=
  propLogic6 _ _ fact1051 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact1177 : FirstCountableTopology (sp0) :=
  propLogic6 _ _ fact1053 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact1178 : SecondCountableTopology (sp0) :=
  propLogic6 _ _ fact1055 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact1179 : BaireSpace (sp0) :=
  propLogic6 _ _ fact1057 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact1180 : T0Space (sp0) :=
  propLogic6 _ _ fact1059 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact1181 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (sp45)) :=
  propLogic6 _ _ fact1108 («conditional_rule.open-extension-t-d» (X := (sp45)))
private theorem fact1182 : TopologyByExample.TDSpace (sp4) :=
  propLogic69 _ _ _ Shared03.fact254 fact1181 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1183 : ¬(T1Space (sp4)) :=
  propLogic46 _ _ _ Shared03.fact255 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1184 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic46 _ _ _ Shared03.fact248 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1185 : ¬(T2Space (sp4)) :=
  propLogic46 _ _ _ Shared03.fact256 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1186 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic46 _ _ _ Shared03.fact245 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1187 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic46 _ _ _ Shared03.fact252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1188 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic46 _ _ _ Shared03.fact253 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1189 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (sp45))) :=
  propLogic30 _ _ fact1115 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact1190 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic51 _ _ _ fact1189 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1191 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (sp45))) :=
  propLogic30 _ _ fact1116 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact1192 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic51 _ _ _ fact1191 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1193 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (sp45))) :=
  propLogic30 _ _ fact1117 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact1194 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic51 _ _ _ fact1193 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1195 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (sp45))) :=
  propLogic30 _ _ fact1118 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact1196 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic51 _ _ _ fact1195 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1197 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (sp45))) :=
  propLogic30 _ _ fact1119 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact1198 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic51 _ _ _ fact1197 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1199 : CompactSpace (TopologyByExample.OpenExtension (sp45)) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact1200 : CompactSpace (sp4) :=
  propLogic69 _ _ _ Shared03.fact240 fact1199 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1201 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (sp45))) :=
  propLogic30 _ _ fact1121 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact1202 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic51 _ _ _ fact1201 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1203 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (sp45))) :=
  propLogic30 _ _ fact1122 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact1204 : ¬(PrespectralSpace (sp4)) :=
  propLogic51 _ _ _ fact1203 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1205 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (sp45))) :=
  propLogic30 _ _ fact1123 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact1206 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic51 _ _ _ fact1205 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1207 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (sp45))) :=
  propLogic30 _ _ fact1124 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact1208 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic51 _ _ _ fact1207 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1209 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic46 _ _ _ Shared03.fact258 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1210 : ¬(Finite (sp4)) :=
  propLogic46 _ _ _ Shared03.fact246 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1211 : Countable (TopologyByExample.OpenExtension (sp45)) :=
  propLogic6 _ _ fact1127 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact1212 : Countable (sp4) :=
  propLogic69 _ _ _ Shared03.fact244 fact1211 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1213 : FirstCountableTopology (TopologyByExample.OpenExtension (sp45)) :=
  propLogic6 _ _ fact1128 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact1214 : FirstCountableTopology (sp4) :=
  propLogic69 _ _ _ Shared03.fact247 fact1213 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1215 : SecondCountableTopology (TopologyByExample.OpenExtension (sp45)) :=
  propLogic6 _ _ fact1129 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact1216 : SecondCountableTopology (sp4) :=
  propLogic69 _ _ _ Shared03.fact250 fact1215 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1217 : BaireSpace (TopologyByExample.OpenExtension (sp45)) :=
  propLogic6 _ _ fact1130 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact1218 : BaireSpace (sp4) :=
  propLogic69 _ _ _ Shared03.fact236 fact1217 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1219 : T0Space (TopologyByExample.OpenExtension (sp45)) :=
  propLogic6 _ _ fact1131 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact1220 : T0Space (sp4) :=
  propLogic69 _ _ _ Shared03.fact251 fact1219 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp45))))
private theorem fact1221 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic30 _ _ fact1084 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1222 : Nonempty (sp23) := by
  have h2687 : Nonempty TopologyByExample.MetricFan := condition887
  let : Nonempty TopologyByExample.MetricFan := h2687
  have h2686 : Nonempty (sp23) := inferInstance
  exact h2686
private theorem fact1223 : ¬(T1Space (sp10)) :=
  have _h2688 : Nonempty (sp23) := condition1222
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact1224 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2691 : Nonempty (sp23) := condition1222
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact1225 : ¬(T2Space (sp10)) :=
  have _h2694 : Nonempty (sp23) := condition1222
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact1226 : TopologyByExample.DSpace (sp10) :=
  propLogic6 _ _ fact1088 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact1227 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic6 _ _ fact1089 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact1228 : TopologyByExample.SoberSpace (sp10) :=
  propLogic6 _ _ fact1090 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact1229 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic30 _ _ fact1091 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact1230 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic30 _ _ fact1092 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact1231 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic30 _ _ fact1093 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact1232 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic30 _ _ fact1094 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact1233 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic30 _ _ fact1095 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact1234 : CompactSpace (sp10) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact1235 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic30 _ _ fact1097 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact1236 : ¬(PrespectralSpace (sp10)) :=
  propLogic30 _ _ fact1098 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact1237 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic30 _ _ fact1099 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact1238 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic30 _ _ fact1100 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact1239 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2723 : Nonempty (sp23) := condition1222
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1240 : ¬(Finite (sp10)) :=
  propLogic30 _ _ fact1102 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact1241 : Countable (sp10) :=
  propLogic6 _ _ fact1103 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact1242 : FirstCountableTopology (sp10) :=
  propLogic6 _ _ fact1104 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact1243 : SecondCountableTopology (sp10) :=
  propLogic6 _ _ fact1105 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact1244 : BaireSpace (sp10) :=
  propLogic6 _ _ fact1106 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact1245 : T0Space (sp10) :=
  propLogic6 _ _ fact1107 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact1246 : TopologyByExample.TDSpace (sp27) :=
  propLogic6 _ _ fact1132 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1247 : Nonempty (sp55) := by
  have h2741 : Nonempty TopologyByExample.MetricFan := condition887
  let : Nonempty TopologyByExample.MetricFan := h2741
  have h2740 : Nonempty (sp55) := inferInstance
  exact h2740
private theorem fact1248 : ¬(T1Space (sp27)) :=
  have _h2742 : Nonempty (sp55) := condition1247
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1249 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2745 : Nonempty (sp55) := condition1247
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1250 : ¬(T2Space (sp27)) :=
  have _h2748 : Nonempty (sp55) := condition1247
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1251 : TopologyByExample.DSpace (sp27) :=
  propLogic6 _ _ fact1136 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1252 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic6 _ _ fact1137 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1253 : TopologyByExample.SoberSpace (sp27) :=
  propLogic6 _ _ fact1138 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1254 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic30 _ _ fact1139 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1255 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic30 _ _ fact1140 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1256 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic30 _ _ fact1141 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1257 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic30 _ _ fact1142 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1258 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic30 _ _ fact1143 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1259 : CompactSpace (sp27) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1260 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic30 _ _ fact1145 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1261 : ¬(PrespectralSpace (sp27)) :=
  propLogic30 _ _ fact1146 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1262 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic30 _ _ fact1147 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1263 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic30 _ _ fact1148 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1264 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2777 : Nonempty (sp55) := condition1247
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1265 : ¬(Finite (sp27)) :=
  propLogic30 _ _ fact1150 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1266 : Countable (sp27) :=
  propLogic6 _ _ fact1151 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1267 : FirstCountableTopology (sp27) :=
  propLogic6 _ _ fact1152 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1268 : SecondCountableTopology (sp27) :=
  propLogic6 _ _ fact1153 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1269 : BaireSpace (sp27) :=
  propLogic6 _ _ fact1154 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1270 : T0Space (sp27) :=
  propLogic6 _ _ fact1155 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1271 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1272 : ¬(T1Space (sp2)) :=
  propLogic59 _ _ _ Shared03.fact603 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1273 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1274 : ¬(T2Space (sp2)) :=
  propLogic59 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1275 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact937 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1276 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact957 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1277 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact952 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1278 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic59 _ _ _ Shared03.fact366 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1279 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic72 _ _ _ Shared02.fact440 Shared03.fact949 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1280 : TopologyByExample.BSpace (sp14) :=
  propLogic73 _ _ _ Shared03.fact235 Shared01.fact759 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1281 : TopologyByExample.BSpace (sp2) :=
  propLogic72 _ _ _ Shared03.fact66 fact1280 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1282 : TopologyByExample.CSpace (sp14) :=
  propLogic73 _ _ _ Shared03.fact237 Shared03.fact946 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1283 : TopologyByExample.CSpace (sp2) :=
  propLogic72 _ _ _ Shared03.fact67 fact1282 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1284 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic72 _ _ _ Shared03.fact69 Shared03.fact934 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1285 : ¬(CompactSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact930 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1286 : LocallyCompactSpace (sp2) :=
  propLogic72 _ _ _ Shared03.fact68 Shared03.fact943 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1287 : PrespectralSpace (sp2) :=
  propLogic72 _ _ _ Shared03.fact378 Shared03.fact932 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1288 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact928 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1289 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic55 _ _ _ Shared03.fact945 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1290 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic59 _ _ _ Shared03.fact609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1291 : ¬(Finite (sp2)) :=
  propLogic59 _ _ _ Shared03.fact595 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1292 : Countable (sp2) :=
  propLogic72 _ _ _ Shared03.fact81 Shared03.fact936 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1293 : FirstCountableTopology (sp2) :=
  propLogic72 _ _ _ Shared03.fact385 Shared03.fact940 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1294 : SecondCountableTopology (sp2) :=
  propLogic72 _ _ _ Shared03.fact384 Shared03.fact951 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1295 : BaireSpace (sp2) :=
  propLogic72 _ _ _ Shared02.fact432 Shared03.fact926 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1296 : T0Space (sp2) :=
  propLogic72 _ _ _ Shared03.fact129 Shared03.fact954 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp14)))
private theorem fact1297 : TopologyByExample.TDSpace (sp14) :=
  propLogic73 _ _ _ Shared03.fact254 Shared01.fact793 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1298 : AlexandrovDiscrete (sp14) :=
  propLogic73 _ _ _ Shared03.fact234 Shared01.fact757 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1299 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic55 _ _ _ Shared03.fact589 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1300 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact249 Shared03.fact600 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1301 : TopologyByExample.BSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact235 Shared03.fact590 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1302 : TopologyByExample.CSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact237 Shared03.fact592 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1303 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact243 Shared03.fact70 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1304 : CompactSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact240 Shared03.fact55 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1305 : LocallyCompactSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact242 Shared03.fact102 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1306 : PrespectralSpace (sp18) :=
  propLogic72 _ _ _ Shared03.fact241 Shared03.fact593 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1307 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic55 _ _ _ Shared03.fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1308 : ¬(Finite (sp18)) :=
  propLogic59 _ _ _ Shared03.fact246 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1309 : TopologyByExample.TDSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact335 Shared03.fact254 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1310 : ¬(T1Space (sp49)) :=
  propLogic55 _ _ _ Shared03.fact255 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic55 _ _ _ Shared03.fact248 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1312 : ¬(T2Space (sp49)) :=
  propLogic55 _ _ _ Shared03.fact256 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1313 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic55 _ _ _ Shared03.fact245 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1314 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic55 _ _ _ Shared03.fact252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1315 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic55 _ _ _ Shared03.fact253 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1316 : AlexandrovDiscrete (sp49) :=
  propLogic72 _ _ _ Shared03.fact63 Shared03.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1317 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact332 Shared03.fact249 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1318 : TopologyByExample.BSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact319 Shared03.fact235 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1319 : TopologyByExample.CSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact321 Shared03.fact237 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1320 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact65 Shared03.fact243 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1321 : CompactSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact52 Shared03.fact240 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1322 : LocallyCompactSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact64 Shared03.fact242 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1323 : PrespectralSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact322 Shared03.fact241 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1324 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic59 _ _ _ Shared03.fact46 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1325 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic59 _ _ _ Shared03.fact106 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1326 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic55 _ _ _ Shared03.fact258 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1327 : ¬(Finite (sp49)) :=
  propLogic55 _ _ _ Shared03.fact246 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1328 : Countable (sp49) :=
  propLogic72 _ _ _ Shared03.fact80 Shared03.fact244 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1329 : FirstCountableTopology (sp49) :=
  propLogic72 _ _ _ Shared03.fact326 Shared03.fact247 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1330 : SecondCountableTopology (sp49) :=
  propLogic72 _ _ _ Shared03.fact333 Shared03.fact250 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1331 : BaireSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact320 Shared03.fact236 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1332 : T0Space (sp49) :=
  propLogic72 _ _ _ Shared03.fact128 Shared03.fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1333 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic46 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1334 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic55 _ _ _ fact1333 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1335 : ¬(T1Space (sp46)) :=
  propLogic46 _ _ _ Shared03.fact603 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1336 : ¬(T1Space (sp19)) :=
  propLogic55 _ _ _ fact1335 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1337 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic46 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1338 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic55 _ _ _ fact1337 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1339 : ¬(T2Space (sp46)) :=
  propLogic46 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1340 : ¬(T2Space (sp19)) :=
  propLogic55 _ _ _ fact1339 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1341 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact245 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1342 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic55 _ _ _ fact1341 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1343 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1344 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic55 _ _ _ fact1343 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1345 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact253 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1346 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic55 _ _ _ fact1345 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1347 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic59 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1348 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic59 _ _ _ Shared01.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1349 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic59 _ _ _ Shared01.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1350 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic59 _ _ _ Shared01.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1351 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic59 _ _ _ Shared01.fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1352 : ¬(CompactSpace (sp19)) :=
  propLogic59 _ _ _ Shared01.fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1353 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic59 _ _ _ Shared01.fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1354 : ¬(PrespectralSpace (sp19)) :=
  propLogic59 _ _ _ Shared01.fact437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1355 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic69 _ _ _ Shared03.fact889 Shared03.fact239 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1356 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic72 _ _ _ Shared01.fact434 fact1355 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1357 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic59 _ _ _ Shared01.fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1358 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic46 _ _ _ Shared03.fact609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1359 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic55 _ _ _ fact1358 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1360 : ¬(Finite (sp19)) :=
  propLogic59 _ _ _ Shared01.fact443 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1361 : Countable (sp46) :=
  propLogic69 _ _ _ Shared03.fact81 Shared03.fact244 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1362 : Countable (sp19) :=
  propLogic72 _ _ _ Shared01.fact440 fact1361 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1363 : FirstCountableTopology (sp46) :=
  propLogic69 _ _ _ Shared03.fact385 Shared03.fact247 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1364 : FirstCountableTopology (sp19) :=
  propLogic72 _ _ _ fact906 fact1363 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1365 : SecondCountableTopology (sp46) :=
  propLogic69 _ _ _ Shared03.fact384 Shared03.fact250 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1366 : SecondCountableTopology (sp19) :=
  propLogic72 _ _ _ fact908 fact1365 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1367 : BaireSpace (sp46) :=
  propLogic69 _ _ _ Shared02.fact432 Shared03.fact236 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1368 : BaireSpace (sp19) :=
  propLogic72 _ _ _ Shared01.fact430 fact1367 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1369 : T0Space (sp46) :=
  propLogic69 _ _ _ Shared03.fact129 Shared03.fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1370 : T0Space (sp19) :=
  propLogic72 _ _ _ Shared01.fact447 fact1369 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp46)))
private theorem fact1371 : TopologyByExample.TDSpace (sp51) :=
  propLogic69 _ _ _ Shared01.fact445 Shared03.fact254 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1372 : ¬(T1Space (sp51)) :=
  propLogic51 _ _ _ Shared03.fact255 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1373 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic51 _ _ _ Shared03.fact248 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1374 : ¬(T2Space (sp51)) :=
  propLogic51 _ _ _ Shared03.fact256 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1375 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic51 _ _ _ Shared03.fact245 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1376 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic51 _ _ _ Shared03.fact252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1377 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic51 _ _ _ Shared03.fact253 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1378 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic46 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1379 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic46 _ _ _ Shared01.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1380 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic46 _ _ _ Shared01.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1381 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic46 _ _ _ Shared01.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1382 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic46 _ _ _ Shared01.fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1383 : ¬(CompactSpace (sp51)) :=
  propLogic46 _ _ _ Shared01.fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1384 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic46 _ _ _ Shared01.fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1385 : ¬(PrespectralSpace (sp51)) :=
  propLogic46 _ _ _ Shared01.fact437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1386 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic69 _ _ _ Shared01.fact434 Shared03.fact239 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1387 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic46 _ _ _ Shared01.fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1388 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic51 _ _ _ Shared03.fact258 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1389 : ¬(Finite (sp51)) :=
  propLogic46 _ _ _ Shared01.fact443 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1390 : Countable (sp51) :=
  propLogic69 _ _ _ Shared01.fact440 Shared03.fact244 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1391 : FirstCountableTopology (sp51) :=
  propLogic69 _ _ _ fact906 Shared03.fact247 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1392 : SecondCountableTopology (sp51) :=
  propLogic69 _ _ _ fact908 Shared03.fact250 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1393 : BaireSpace (sp51) :=
  propLogic69 _ _ _ Shared01.fact430 Shared03.fact236 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1394 : T0Space (sp51) :=
  propLogic69 _ _ _ Shared01.fact447 Shared03.fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1395 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic51 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1396 : ¬(T1Space (sp54)) :=
  propLogic51 _ _ _ Shared03.fact603 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1397 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic51 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1398 : ¬(T2Space (sp54)) :=
  propLogic51 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1399 : TopologyByExample.DSpace (sp54) :=
  propLogic69 _ _ _ Shared01.fact442 Shared03.fact370 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1400 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic69 _ _ _ Shared01.fact448 Shared03.fact372 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1401 : TopologyByExample.SoberSpace (sp54) :=
  propLogic69 _ _ _ Shared01.fact438 Shared03.fact371 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1402 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic46 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1403 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic46 _ _ _ Shared01.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1404 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic46 _ _ _ Shared01.fact428 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1405 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic46 _ _ _ Shared01.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1406 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic46 _ _ _ Shared01.fact439 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1407 : ¬(CompactSpace (sp54)) :=
  propLogic46 _ _ _ Shared01.fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1408 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic46 _ _ _ Shared01.fact424 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1409 : ¬(PrespectralSpace (sp54)) :=
  propLogic46 _ _ _ Shared01.fact437 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1410 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic69 _ _ _ Shared01.fact434 Shared03.fact889 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1411 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic46 _ _ _ Shared01.fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1412 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic51 _ _ _ Shared03.fact609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1413 : ¬(Finite (sp54)) :=
  propLogic46 _ _ _ Shared01.fact443 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1414 : Countable (sp54) :=
  propLogic69 _ _ _ Shared01.fact440 Shared03.fact81 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1415 : FirstCountableTopology (sp54) :=
  propLogic69 _ _ _ fact906 Shared03.fact385 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1416 : SecondCountableTopology (sp54) :=
  propLogic69 _ _ _ fact908 Shared03.fact384 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1417 : BaireSpace (sp54) :=
  propLogic69 _ _ _ Shared01.fact430 Shared02.fact432 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1418 : T0Space (sp54) :=
  propLogic69 _ _ _ Shared01.fact447 Shared03.fact129 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1419 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic30 _ _ fact1334 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1420 : Nonempty (sp19) := by
  have h3091 : Nonempty TopologyByExample.MetricFan := condition887
  let : Nonempty TopologyByExample.MetricFan := h3091
  have h3090 : Nonempty (sp19) := inferInstance
  exact h3090
private theorem fact1421 : ¬(T1Space (sp8)) :=
  have _h3092 : Nonempty (sp19) := condition1420
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact1422 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h3095 : Nonempty (sp19) := condition1420
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact1423 : ¬(T2Space (sp8)) :=
  have _h3098 : Nonempty (sp19) := condition1420
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact1424 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic30 _ _ fact1342 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact1425 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic30 _ _ fact1344 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact1426 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic30 _ _ fact1346 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact1427 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic30 _ _ fact1347 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact1428 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic30 _ _ fact1348 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact1429 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic30 _ _ fact1349 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact1430 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic30 _ _ fact1350 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact1431 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic30 _ _ fact1351 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact1432 : CompactSpace (sp8) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact1433 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic30 _ _ fact1353 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact1434 : ¬(PrespectralSpace (sp8)) :=
  propLogic30 _ _ fact1354 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact1435 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic6 _ _ fact1356 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact1436 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic30 _ _ fact1357 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact1437 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h3127 : Nonempty (sp19) := condition1420
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1438 : ¬(Finite (sp8)) :=
  propLogic30 _ _ fact1360 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact1439 : Countable (sp8) :=
  propLogic6 _ _ fact1362 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact1440 : FirstCountableTopology (sp8) :=
  propLogic6 _ _ fact1364 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact1441 : SecondCountableTopology (sp8) :=
  propLogic6 _ _ fact1366 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact1442 : BaireSpace (sp8) :=
  propLogic6 _ _ fact1368 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact1443 : T0Space (sp8) :=
  propLogic6 _ _ fact1370 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact1444 : TopologyByExample.TDSpace (sp24) :=
  propLogic6 _ _ fact1371 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1445 : Nonempty (sp51) := by
  have h3145 : Nonempty TopologyByExample.MetricFan := condition887
  let : Nonempty TopologyByExample.MetricFan := h3145
  have h3144 : Nonempty (sp51) := inferInstance
  exact h3144
private theorem fact1446 : ¬(T1Space (sp24)) :=
  have _h3146 : Nonempty (sp51) := condition1445
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact1447 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3149 : Nonempty (sp51) := condition1445
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact1448 : ¬(T2Space (sp24)) :=
  have _h3152 : Nonempty (sp51) := condition1445
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact1449 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic30 _ _ fact1375 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact1450 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic30 _ _ fact1376 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact1451 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic30 _ _ fact1377 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact1452 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic30 _ _ fact1378 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact1453 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic30 _ _ fact1379 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact1454 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic30 _ _ fact1380 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact1455 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic30 _ _ fact1381 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact1456 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic30 _ _ fact1382 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact1457 : CompactSpace (sp24) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact1458 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic30 _ _ fact1384 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact1459 : ¬(PrespectralSpace (sp24)) :=
  propLogic30 _ _ fact1385 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact1460 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic6 _ _ fact1386 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic30 _ _ fact1387 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3181 : Nonempty (sp51) := condition1445
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1463 : ¬(Finite (sp24)) :=
  propLogic30 _ _ fact1389 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact1464 : Countable (sp24) :=
  propLogic6 _ _ fact1390 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact1465 : FirstCountableTopology (sp24) :=
  propLogic6 _ _ fact1391 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact1466 : SecondCountableTopology (sp24) :=
  propLogic6 _ _ fact1392 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact1467 : BaireSpace (sp24) :=
  propLogic6 _ _ fact1393 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact1468 : T0Space (sp24) :=
  propLogic6 _ _ fact1394 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact1469 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic30 _ _ fact1395 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1470 : Nonempty (sp54) := by
  have h3199 : Nonempty TopologyByExample.MetricFan := condition887
  let : Nonempty TopologyByExample.MetricFan := h3199
  have h3198 : Nonempty (sp54) := inferInstance
  exact h3198
private theorem fact1471 : ¬(T1Space (sp26)) :=
  have _h3200 : Nonempty (sp54) := condition1470
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h3203 : Nonempty (sp54) := condition1470
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact1473 : ¬(T2Space (sp26)) :=
  have _h3206 : Nonempty (sp54) := condition1470
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact1474 : TopologyByExample.DSpace (sp26) :=
  propLogic6 _ _ fact1399 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact1475 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic6 _ _ fact1400 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact1476 : TopologyByExample.SoberSpace (sp26) :=
  propLogic6 _ _ fact1401 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact1477 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic30 _ _ fact1402 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact1478 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic30 _ _ fact1403 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact1479 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic30 _ _ fact1404 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact1480 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic30 _ _ fact1405 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact1481 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic30 _ _ fact1406 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact1482 : CompactSpace (sp26) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact1483 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic30 _ _ fact1408 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact1484 : ¬(PrespectralSpace (sp26)) :=
  propLogic30 _ _ fact1409 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact1485 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic6 _ _ fact1410 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact1486 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic30 _ _ fact1411 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact1487 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h3235 : Nonempty (sp54) := condition1470
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1488 : ¬(Finite (sp26)) :=
  propLogic30 _ _ fact1413 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact1489 : Countable (sp26) :=
  propLogic6 _ _ fact1414 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact1490 : FirstCountableTopology (sp26) :=
  propLogic6 _ _ fact1415 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact1491 : SecondCountableTopology (sp26) :=
  propLogic6 _ _ fact1416 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact1492 : BaireSpace (sp26) :=
  propLogic6 _ _ fact1417 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact1493 : T0Space (sp26) :=
  propLogic6 _ _ fact1418 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact1494 : TopologyByExample.TDSpace (sp60) :=
  propLogic6 _ _ Shared01.fact445 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MetricFan)))
private theorem fact1495 : ¬(T1Space (sp60)) :=
  have _h3252 : Nonempty TopologyByExample.MetricFan := condition887
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact1496 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3255 : Nonempty TopologyByExample.MetricFan := condition887
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1497 : ¬(T2Space (sp60)) :=
  have _h3258 : Nonempty TopologyByExample.MetricFan := condition887
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact1498 : TopologyByExample.DSpace (sp60) :=
  propLogic6 _ _ Shared01.fact442 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1499 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic6 _ _ Shared01.fact448 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MetricFan)))
private theorem fact1500 : TopologyByExample.SoberSpace (sp60) :=
  propLogic6 _ _ Shared01.fact438 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MetricFan)))
private theorem fact1501 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic30 _ _ Shared01.fact425 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MetricFan)))
private theorem fact1502 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic30 _ _ Shared01.fact446 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MetricFan)))
private theorem fact1503 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic30 _ _ Shared01.fact428 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1504 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic30 _ _ Shared01.fact427 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1505 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic30 _ _ Shared01.fact439 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1506 : CompactSpace (sp60) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1507 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic30 _ _ Shared01.fact424 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1508 : ¬(PrespectralSpace (sp60)) :=
  propLogic30 _ _ Shared01.fact437 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MetricFan)))
private theorem fact1509 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic6 _ _ Shared01.fact434 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MetricFan)))
private theorem fact1510 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic30 _ _ Shared01.fact444 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MetricFan)))
private theorem fact1511 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3287 : Nonempty TopologyByExample.MetricFan := condition887
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1512 : ¬(Finite (sp60)) :=
  propLogic30 _ _ Shared01.fact443 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MetricFan)))
private theorem fact1513 : Countable (sp60) :=
  propLogic6 _ _ Shared01.fact440 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1514 : FirstCountableTopology (sp60) :=
  propLogic6 _ _ fact906 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1515 : SecondCountableTopology (sp60) :=
  propLogic6 _ _ fact908 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1516 : BaireSpace (sp60) :=
  propLogic6 _ _ Shared01.fact430 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact1517 : T0Space (sp60) :=
  propLogic6 _ _ Shared01.fact447 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact1518 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic70 _ _ _ Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1519 : ¬(T1Space (sp17)) :=
  propLogic70 _ _ _ Shared03.fact603 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1520 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic70 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1521 : ¬(T2Space (sp17)) :=
  propLogic70 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1522 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic51 _ _ _ Shared03.fact245 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1523 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic71 _ _ _ fact1522 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1524 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic51 _ _ _ Shared03.fact252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1525 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic71 _ _ _ fact1524 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1526 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic51 _ _ _ Shared03.fact253 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1527 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic71 _ _ _ fact1526 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1528 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic70 _ _ _ Shared03.fact366 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1529 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact224 Shared03.fact249 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1530 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic73 _ _ _ Shared02.fact440 fact1529 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1531 : TopologyByExample.BSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact199 Shared03.fact235 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1532 : TopologyByExample.BSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact66 fact1531 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1533 : TopologyByExample.CSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact203 Shared03.fact237 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1534 : TopologyByExample.CSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact67 fact1533 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1535 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact211 Shared03.fact243 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1536 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact69 fact1535 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1537 : ¬(CompactSpace (sp48)) :=
  propLogic46 _ _ _ Shared03.fact207 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1538 : ¬(CompactSpace (sp17)) :=
  propLogic71 _ _ _ fact1537 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1539 : LocallyCompactSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact210 Shared03.fact242 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1540 : LocallyCompactSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact68 fact1539 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1541 : PrespectralSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact208 Shared03.fact241 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1542 : PrespectralSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact378 fact1541 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1543 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact204 Shared03.fact239 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1544 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact889 fact1543 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1545 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic46 _ _ _ Shared03.fact220 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1546 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic71 _ _ _ fact1545 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1547 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic70 _ _ _ Shared03.fact609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1548 : ¬(Finite (sp17)) :=
  propLogic70 _ _ _ Shared03.fact595 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1549 : Countable (sp48) :=
  propLogic69 _ _ _ Shared03.fact212 Shared03.fact244 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1550 : Countable (sp17) :=
  propLogic73 _ _ _ Shared03.fact81 fact1549 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1551 : FirstCountableTopology (sp48) :=
  propLogic69 _ _ _ Shared03.fact215 Shared03.fact247 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1552 : FirstCountableTopology (sp17) :=
  propLogic73 _ _ _ Shared03.fact385 fact1551 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1553 : SecondCountableTopology (sp48) :=
  propLogic69 _ _ _ Shared03.fact225 Shared03.fact250 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1554 : SecondCountableTopology (sp17) :=
  propLogic73 _ _ _ Shared03.fact384 fact1553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1555 : BaireSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact201 Shared03.fact236 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1556 : BaireSpace (sp17) :=
  propLogic73 _ _ _ Shared02.fact432 fact1555 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1557 : T0Space (sp48) :=
  propLogic69 _ _ _ Shared03.fact228 Shared03.fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1558 : T0Space (sp17) :=
  propLogic73 _ _ _ Shared03.fact129 fact1557 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1559 : TopologyByExample.TDSpace (sp48) :=
  propLogic69 _ _ _ Shared03.fact229 Shared03.fact254 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1560 : ¬(T1Space (sp48)) :=
  propLogic46 _ _ _ Shared03.fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1561 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic46 _ _ _ Shared03.fact219 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1562 : ¬(T2Space (sp48)) :=
  propLogic46 _ _ _ Shared03.fact232 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1563 : AlexandrovDiscrete (sp48) :=
  propLogic69 _ _ _ Shared03.fact198 Shared03.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1564 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic46 _ _ _ Shared03.fact218 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1565 : ¬(Finite (sp48)) :=
  propLogic46 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1566 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic30 _ _ fact1518 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1567 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3401 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1568 : Nonempty (sp17) := by
  have h3402 : Nonempty TopologyByExample.NatTopScottSpace := condition1567
  let : Nonempty TopologyByExample.NatTopScottSpace := h3402
  have h3400 : Nonempty (sp17) := inferInstance
  exact h3400
private theorem fact1569 : ¬(T1Space (sp6)) :=
  have _h3403 : Nonempty (sp17) := condition1568
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact1570 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h3406 : Nonempty (sp17) := condition1568
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact1571 : ¬(T2Space (sp6)) :=
  have _h3409 : Nonempty (sp17) := condition1568
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact1572 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic30 _ _ fact1523 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact1573 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic30 _ _ fact1525 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact1574 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic30 _ _ fact1527 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact1575 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic30 _ _ fact1528 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact1576 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic6 _ _ fact1530 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact1577 : TopologyByExample.BSpace (sp6) :=
  propLogic6 _ _ fact1532 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact1578 : TopologyByExample.CSpace (sp6) :=
  propLogic6 _ _ fact1534 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact1579 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic6 _ _ fact1536 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact1580 : CompactSpace (sp6) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact1581 : LocallyCompactSpace (sp6) :=
  propLogic6 _ _ fact1540 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact1582 : PrespectralSpace (sp6) :=
  propLogic6 _ _ fact1542 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact1583 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic6 _ _ fact1544 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact1584 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic30 _ _ fact1546 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact1585 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h3438 : Nonempty (sp17) := condition1568
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact1586 : ¬(Finite (sp6)) :=
  propLogic30 _ _ fact1548 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact1587 : Countable (sp6) :=
  propLogic6 _ _ fact1550 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact1588 : FirstCountableTopology (sp6) :=
  propLogic6 _ _ fact1552 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact1589 : SecondCountableTopology (sp6) :=
  propLogic6 _ _ fact1554 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact1590 : BaireSpace (sp6) :=
  propLogic6 _ _ fact1556 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact1591 : T0Space (sp6) :=
  propLogic6 _ _ fact1558 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact1592 : TopologyByExample.TDSpace (sp21) :=
  propLogic6 _ _ fact1559 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1593 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3456 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1594 : Nonempty (sp48) := by
  have h3457 : Nonempty TopologyByExample.KhalimskyLine := condition1593
  let : Nonempty TopologyByExample.KhalimskyLine := h3457
  have h3455 : Nonempty (sp48) := inferInstance
  exact h3455
private theorem fact1595 : ¬(T1Space (sp21)) :=
  have _h3458 : Nonempty (sp48) := condition1594
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact1596 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h3461 : Nonempty (sp48) := condition1594
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact1597 : ¬(T2Space (sp21)) :=
  have _h3464 : Nonempty (sp48) := condition1594
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact1598 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic30 _ _ fact1522 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact1599 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic30 _ _ fact1524 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact1600 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic30 _ _ fact1526 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact1601 : AlexandrovDiscrete (sp21) :=
  propLogic6 _ _ fact1563 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact1602 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic6 _ _ fact1529 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact1603 : TopologyByExample.BSpace (sp21) :=
  propLogic6 _ _ fact1531 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact1604 : TopologyByExample.CSpace (sp21) :=
  propLogic6 _ _ fact1533 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact1605 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic6 _ _ fact1535 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact1606 : CompactSpace (sp21) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact1607 : LocallyCompactSpace (sp21) :=
  propLogic6 _ _ fact1539 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact1608 : PrespectralSpace (sp21) :=
  propLogic6 _ _ fact1541 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact1609 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic6 _ _ fact1543 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact1610 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic30 _ _ fact1545 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact1611 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h3493 : Nonempty (sp48) := condition1594
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1612 : ¬(Finite (sp21)) :=
  propLogic30 _ _ fact1565 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact1613 : Countable (sp21) :=
  propLogic6 _ _ fact1549 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact1614 : FirstCountableTopology (sp21) :=
  propLogic6 _ _ fact1551 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact1615 : SecondCountableTopology (sp21) :=
  propLogic6 _ _ fact1553 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact1616 : BaireSpace (sp21) :=
  propLogic6 _ _ fact1555 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact1617 : T0Space (sp21) :=
  propLogic6 _ _ fact1557 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact1618 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic46 _ _ _ Shared03.fact366 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1619 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic69 _ _ _ Shared02.fact440 Shared03.fact249 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1620 : TopologyByExample.BSpace (sp46) :=
  propLogic69 _ _ _ Shared03.fact66 Shared03.fact235 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1621 : TopologyByExample.CSpace (sp46) :=
  propLogic69 _ _ _ Shared03.fact67 Shared03.fact237 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1622 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic69 _ _ _ Shared03.fact69 Shared03.fact243 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1623 : CompactSpace (sp46) :=
  propLogic69 _ _ _ Shared03.fact54 Shared03.fact240 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1624 : LocallyCompactSpace (sp46) :=
  propLogic69 _ _ _ Shared03.fact68 Shared03.fact242 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1625 : PrespectralSpace (sp46) :=
  propLogic69 _ _ _ Shared03.fact378 Shared03.fact241 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1626 : TopologicalSpace.NoetherianSpace (sp46) :=
  propLogic69 _ _ _ Shared03.fact53 Shared03.fact238 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1627 : ¬(Finite (sp46)) :=
  propLogic46 _ _ _ Shared03.fact595 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1628 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic14 _ _ _ Shared01.fact429 Shared01.fact431 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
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
theorem witness72 : (TopologyByExample.TDSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (T1Space TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (T2Space TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.DSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(CompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(PrespectralSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(Finite TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(Countable TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(BaireSpace TopologyByExample.MisraSparse.EnumeratedLimit)) := ⟨Shared02.fact396, Shared02.fact395, Shared02.fact402, Shared02.fact394, Shared02.fact417, Shared02.fact427, Shared02.fact412, Shared02.fact393, Shared02.fact422, Shared02.fact398, Shared02.fact397, Shared02.fact413, Shared02.fact406, Shared02.fact410, Shared02.fact411, Shared02.fact403, Shared02.fact421, Shared02.fact428, Shared02.fact419, Shared02.fact416, Shared02.fact420, Shared02.fact423, Shared02.fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (TopologyByExample.MisraSparse.EnumeratedLimit) = (fun i ↦ (32895 : Nat).testBit i.val) :=
  Core.mk_realises 32895 (dec_true Shared02.fact396) (dec_true Shared02.fact395) (dec_true Shared02.fact402) (dec_true Shared02.fact394) (dec_true Shared02.fact417) (dec_true Shared02.fact427) (dec_true Shared02.fact412) (dec_false Shared02.fact393) (dec_false Shared02.fact422) (dec_false Shared02.fact398) (dec_false Shared02.fact397) (dec_false Shared02.fact413) (dec_false Shared02.fact406) (dec_false Shared02.fact410) (dec_false Shared02.fact411) (dec_true Shared02.fact403) (dec_false Shared02.fact421) (dec_false Shared02.fact428) (dec_false Shared02.fact419) (dec_false Shared02.fact416) (dec_false Shared02.fact420) (dec_false Shared02.fact423) (dec_false Shared02.fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraSparse.EnumeratedLimit), inferInstance, Shared02.fact424, realises72⟩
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
-- 00000000111111111001110: sum(nat-top-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness496 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact897, Shared00.fact899, Shared00.fact891, Shared00.fact901, Shared00.fact887, Shared00.fact902, Shared00.fact896, Shared00.fact877, Shared00.fact894, Shared00.fact878, Shared00.fact880, Shared00.fact885, Shared00.fact883, Shared00.fact892, Shared00.fact884, Shared00.fact882, fact378, Shared00.fact905, fact379, Shared00.fact886, Shared00.fact888, Shared00.fact895, Shared00.fact879⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises496 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  Core.mk_realises 3800832 (dec_false Shared00.fact897) (dec_false Shared00.fact899) (dec_false Shared00.fact891) (dec_false Shared00.fact901) (dec_false Shared00.fact887) (dec_false Shared00.fact902) (dec_false Shared00.fact896) (dec_false Shared00.fact877) (dec_true Shared00.fact894) (dec_true Shared00.fact878) (dec_true Shared00.fact880) (dec_true Shared00.fact885) (dec_true Shared00.fact883) (dec_true Shared00.fact892) (dec_true Shared00.fact884) (dec_true Shared00.fact882) (dec_true fact378) (dec_false Shared00.fact905) (dec_false fact379) (dec_true Shared00.fact886) (dec_true Shared00.fact888) (dec_true Shared00.fact895) (dec_false Shared00.fact879)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow496 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact898, realises496⟩
-- 10000001111111111001110: nat-upper-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness497 : (TopologyByExample.TDSpace TopologyByExample.NatUpperSpace) ∧ (¬(T1Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace)) ∧ (¬(T2Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace) ∧ (CompactSpace TopologyByExample.NatUpperSpace) ∧ (LocallyCompactSpace TopologyByExample.NatUpperSpace) ∧ (PrespectralSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace)) ∧ (¬(Finite TopologyByExample.NatUpperSpace)) ∧ (Countable TopologyByExample.NatUpperSpace) ∧ (FirstCountableTopology TopologyByExample.NatUpperSpace) ∧ (SecondCountableTopology TopologyByExample.NatUpperSpace) ∧ (¬(BaireSpace TopologyByExample.NatUpperSpace)) := ⟨Shared03.fact286, Shared03.fact558, Shared03.fact728, Shared03.fact739, Shared03.fact88, Shared03.fact283, Shared03.fact284, Shared03.fact74, Shared03.fact983, Shared03.fact260, Shared03.fact263, Shared03.fact76, Shared03.fact59, Shared03.fact75, Shared03.fact268, Shared03.fact265, Shared03.fact58, Shared03.fact743, Shared03.fact273, Shared03.fact84, Shared03.fact275, Shared03.fact281, Shared03.fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises497 : Core.studyRow (TopologyByExample.NatUpperSpace) = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  Core.mk_realises 3800961 (dec_true Shared03.fact286) (dec_false Shared03.fact558) (dec_false Shared03.fact728) (dec_false Shared03.fact739) (dec_false Shared03.fact88) (dec_false Shared03.fact283) (dec_false Shared03.fact284) (dec_true Shared03.fact74) (dec_true Shared03.fact983) (dec_true Shared03.fact260) (dec_true Shared03.fact263) (dec_true Shared03.fact76) (dec_true Shared03.fact59) (dec_true Shared03.fact75) (dec_true Shared03.fact268) (dec_true Shared03.fact265) (dec_true Shared03.fact58) (dec_false Shared03.fact743) (dec_false Shared03.fact273) (dec_true Shared03.fact84) (dec_true Shared03.fact275) (dec_true Shared03.fact281) (dec_false Shared03.fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow497 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatUpperSpace), inferInstance, Shared03.fact133, realises497⟩
-- 00000000000000000000001: closed-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness499 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises499 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow499 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact403, realises499⟩
-- 10000000000000000000001: sum(misra-e0, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness500 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises500 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  Core.mk_realises 4194305 (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow500 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact428, realises500⟩
-- 10001000000000000000001: sum(misra-e0, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness502 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises502 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  Core.mk_realises 4194321 (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow502 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact452, realises502⟩
-- 11001000000000000000001: sum(misra-e0, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness503 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises503 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  Core.mk_realises 4194323 (dec_true fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow503 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact476, realises503⟩
-- 00001110000000000000001: sum(misra-e0, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness507 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact477, fact478, fact479, fact480, fact481, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises507 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194416 : Nat).testBit i.val) :=
  Core.mk_realises 4194416 (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_true fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_true fact500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow507 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact501, realises507⟩
-- 10001110000000000000001: product(misra-e0, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness508 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact502, fact503, fact504, fact505, fact506, fact508, fact507, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises508 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  Core.mk_realises 4194417 (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact506) (dec_true fact508) (dec_true fact507) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow508 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact525, realises508⟩
-- 11001110000000000000001: product(misra-e0, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness509 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact526, fact527, fact528, fact529, fact530, fact532, fact531, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises509 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  Core.mk_realises 4194419 (dec_true fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_true fact532) (dec_true fact531) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow509 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact549, realises509⟩
-- 00000000000010000000001: closed-extension(open-extension(sum(misra-e0, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness513 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact550, fact552, fact554, fact558, fact551, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact553, fact569, fact576, fact577, fact578, fact574, fact579, fact580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises513 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  Core.mk_realises 4198400 (dec_false fact550) (dec_false fact552) (dec_false fact554) (dec_false fact558) (dec_false fact551) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_false fact553) (dec_false fact569) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact574) (dec_false fact579) (dec_true fact580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow513 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact581, realises513⟩
-- 10001110000010000000001: open-extension(product(misra-e0, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness521 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact582, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises521 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  Core.mk_realises 4198513 (dec_true fact582) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_true fact588) (dec_true fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_true fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_true fact605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow521 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact606, realises521⟩
-- 00000000000000010000001: closed-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness578 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises578 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  Core.mk_realises 4227072 (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_true fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow578 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact630, realises578⟩
-- 10000000000000010000001: sum(misra-e0, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness579 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises579 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  Core.mk_realises 4227073 (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow579 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact654, realises579⟩
-- 10001000000000010000001: sum(misra-e0, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness581 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises581 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  Core.mk_realises 4227089 (dec_true fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow581 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact678, realises581⟩
-- 11001000000000010000001: sum(misra-e0, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness582 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) := ⟨fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises582 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  Core.mk_realises 4227091 (dec_true fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow582 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)), inferInstance, fact702, realises582⟩
-- 00001110000000010000001: sum(misra-e0, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness587 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises587 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4227184 : Nat).testBit i.val) :=
  Core.mk_realises 4227184 (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow587 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact726, realises587⟩
-- 10001110000000010000001: closed-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness588 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) := ⟨fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises588 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  Core.mk_realises 4227185 (dec_true fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_true fact732) (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow588 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)), inferInstance, fact750, realises588⟩
-- 11111110000000010000001: misra-e0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness591 : (TopologyByExample.TDSpace TopologyByExample.MisraE0) ∧ (T1Space TopologyByExample.MisraE0) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraE0) ∧ (T2Space TopologyByExample.MisraE0) ∧ (TopologyByExample.DSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraE0) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0)) ∧ (¬(CompactSpace TopologyByExample.MisraE0)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraE0)) ∧ (¬(PrespectralSpace TopologyByExample.MisraE0)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraE0) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraE0)) ∧ (¬(Finite TopologyByExample.MisraE0)) ∧ (¬(Countable TopologyByExample.MisraE0)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraE0)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraE0)) ∧ (BaireSpace TopologyByExample.MisraE0) := ⟨fact14, fact8, fact17, fact7, fact85, fact482, fact28, fact12, fact15, fact24, fact26, fact32, fact35, fact31, fact23, fact222, fact40, fact22, fact45, fact48, fact51, fact53, fact426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises591 : Core.studyRow (TopologyByExample.MisraE0) = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  Core.mk_realises 4227199 (dec_true fact14) (dec_true fact8) (dec_true fact17) (dec_true fact7) (dec_true fact85) (dec_true fact482) (dec_true fact28) (dec_false fact12) (dec_false fact15) (dec_false fact24) (dec_false fact26) (dec_false fact32) (dec_false fact35) (dec_false fact31) (dec_false fact23) (dec_true fact222) (dec_false fact40) (dec_false fact22) (dec_false fact45) (dec_false fact48) (dec_false fact51) (dec_false fact53) (dec_true fact426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow591 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraE0), inferInstance, fact19, realises591⟩
-- 00000000000010010000001: closed-extension(open-extension(sum(misra-e0, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness595 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact751, fact753, fact755, fact759, fact752, fact754, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact777, fact778, fact779, fact775, fact780, fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises595 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  Core.mk_realises 4231168 (dec_false fact751) (dec_false fact753) (dec_false fact755) (dec_false fact759) (dec_false fact752) (dec_false fact754) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_false fact770) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact775) (dec_false fact780) (dec_true fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow595 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact782, realises595⟩
-- 10001000000010010000001: open-extension(sum(misra-e0, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness598 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) := ⟨fact783, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises598 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  Core.mk_realises 4231185 (dec_true fact783) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow598 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))), inferInstance, fact807, realises598⟩
-- 10001110000010010000001: open-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness603 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises603 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  Core.mk_realises 4231281 (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow603 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraE0)), inferInstance, fact831, realises603⟩
-- 11001110000000010001001: sum(metric-fan, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness711 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises711 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  Core.mk_realises 4751475 (dec_true fact832) (dec_true fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_true fact837) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow711 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact855, realises711⟩
-- 11111110000000010100101: michael-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness884 : (TopologyByExample.TDSpace TopologyByExample.MichaelLine) ∧ (T1Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.KCSpace TopologyByExample.MichaelLine) ∧ (T2Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.DSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.MichaelLine) ∧ (¬(AlexandrovDiscrete TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(CompactSpace TopologyByExample.MichaelLine)) ∧ (¬(LocallyCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(PrespectralSpace TopologyByExample.MichaelLine)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MichaelLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine)) ∧ (ZeroDimensionalSpace TopologyByExample.MichaelLine) ∧ (¬(Finite TopologyByExample.MichaelLine)) ∧ (¬(Countable TopologyByExample.MichaelLine)) ∧ (FirstCountableTopology TopologyByExample.MichaelLine) ∧ (¬(SecondCountableTopology TopologyByExample.MichaelLine)) ∧ (BaireSpace TopologyByExample.MichaelLine) := ⟨fact859, fact858, fact860, fact857, fact861, fact862, fact863, fact866, fact867, fact869, fact868, fact870, fact871, fact865, fact872, fact873, fact874, fact875, fact877, fact880, fact881, fact882, fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises884 : Core.studyRow (TopologyByExample.MichaelLine) = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  Core.mk_realises 5406847 (dec_true fact859) (dec_true fact858) (dec_true fact860) (dec_true fact857) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_false fact866) (dec_false fact867) (dec_false fact869) (dec_false fact868) (dec_false fact870) (dec_false fact871) (dec_false fact865) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_true fact875) (dec_false fact877) (dec_false fact880) (dec_true fact881) (dec_false fact882) (dec_true fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow884 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MichaelLine), inferInstance, fact884, realises884⟩
-- 11001110000000000000111: product(metric-fan, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness894 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact885, fact886, fact888, fact889, fact890, fact892, fact891, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact907, fact909, fact910⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises894 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  Core.mk_realises 7340147 (dec_true fact885) (dec_true fact886) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_true fact892) (dec_true fact891) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact907) (dec_true fact909) (dec_true fact910)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow894 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact911, realises894⟩
-- 10001110000010000000111: open-extension(product(metric-fan, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness901 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact912, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises901 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  Core.mk_realises 7344241 (dec_true fact912) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_true fact918) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact933) (dec_true fact934) (dec_true fact935)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow901 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344241 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact936, realises901⟩
-- 00000000000101100000111: sum(nat-top-scott, sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness927 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact937, fact938, fact939, fact940, fact942, fact944, fact946, fact947, fact951, fact954, fact957, fact960, fact962, fact965, fact968, fact970, fact972, fact973, fact974, fact977, fact979, fact981, fact983⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises927 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  Core.mk_realises 7366656 (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact942) (dec_false fact944) (dec_false fact946) (dec_false fact947) (dec_false fact951) (dec_false fact954) (dec_false fact957) (dec_true fact960) (dec_false fact962) (dec_true fact965) (dec_true fact968) (dec_false fact970) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact977) (dec_true fact979) (dec_true fact981) (dec_true fact983)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow927 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact985, realises927⟩
-- 10000000000101100000111: sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness928 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact986, fact987, fact988, fact989, fact941, fact943, fact945, fact991, fact950, fact953, fact956, fact959, fact961, fact964, fact967, fact969, fact971, fact992, fact993, fact976, fact978, fact980, fact982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises928 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  Core.mk_realises 7366657 (dec_true fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact941) (dec_false fact943) (dec_false fact945) (dec_false fact991) (dec_false fact950) (dec_false fact953) (dec_false fact956) (dec_true fact959) (dec_false fact961) (dec_true fact964) (dec_true fact967) (dec_false fact969) (dec_false fact971) (dec_false fact992) (dec_false fact993) (dec_false fact976) (dec_true fact978) (dec_true fact980) (dec_true fact982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow928 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact984, realises928⟩
-- 00000000000111100000111: sum(nat-top-scott, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness939 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1007, fact1008, fact1009, fact1010, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises939 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  Core.mk_realises 7370752 (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_true fact1007) (dec_true fact1008) (dec_true fact1009) (dec_false fact1010) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_true fact1017) (dec_true fact1018)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow939 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1019, realises939⟩
-- 10000000000111100000111: product(nat-two-tops-alexandrov, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness940 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared02.fact737, Shared02.fact740, Shared02.fact728, Shared02.fact741, Shared02.fact724, Shared02.fact742, Shared02.fact735, fact990, fact949, fact952, fact955, fact958, fact1006, fact963, fact966, Shared02.fact722, fact1011, fact1020, fact1021, fact975, Shared02.fact727, Shared02.fact731, Shared02.fact721⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises940 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  Core.mk_realises 7370753 (dec_true Shared02.fact737) (dec_false Shared02.fact740) (dec_false Shared02.fact728) (dec_false Shared02.fact741) (dec_false Shared02.fact724) (dec_false Shared02.fact742) (dec_false Shared02.fact735) (dec_false fact990) (dec_false fact949) (dec_false fact952) (dec_false fact955) (dec_true fact958) (dec_true fact1006) (dec_true fact963) (dec_true fact966) (dec_false Shared02.fact722) (dec_false fact1011) (dec_false fact1020) (dec_false fact1021) (dec_false fact975) (dec_true Shared02.fact727) (dec_true Shared02.fact731) (dec_true Shared02.fact721)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow940 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact738, realises940⟩
-- 00000000000000000001111: sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1015 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1023, fact1025, fact1027, fact1029, fact1031, fact1033, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1045, fact1046, fact1048, fact1049, fact1051, fact1053, fact1055, fact1057⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1015 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  Core.mk_realises 7864320 (dec_false fact1023) (dec_false fact1025) (dec_false fact1027) (dec_false fact1029) (dec_false fact1031) (dec_false fact1033) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1045) (dec_false fact1046) (dec_false fact1048) (dec_false fact1049) (dec_true fact1051) (dec_true fact1053) (dec_true fact1055) (dec_true fact1057)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1015 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1059, realises1015⟩
-- 10000000000000000001111: sum(metric-fan, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1016 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1016 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  Core.mk_realises 7864321 (dec_true fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_true fact1080) (dec_true fact1081) (dec_true fact1082)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1016 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1083, realises1016⟩
-- 00001110000000000001111: sum(metric-fan, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1019 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1019 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  Core.mk_realises 7864432 (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_true fact1088) (dec_true fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_true fact1104) (dec_true fact1105) (dec_true fact1106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1019 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1107, realises1019⟩
-- 10001110000000000001111: product(metric-fan, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1020 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1108, fact1109, fact1110, fact1111, fact1112, fact1114, fact1113, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1020 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  Core.mk_realises 7864433 (dec_true fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_true fact1114) (dec_true fact1113) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_true fact1128) (dec_true fact1129) (dec_true fact1130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1020 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1131, realises1020⟩
-- 11001110000000000001111: sum(metric-fan, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1021 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1021 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  Core.mk_realises 7864435 (dec_true fact1132) (dec_true fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_true fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153) (dec_true fact1154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1021 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1155, realises1021⟩
-- 00000000000010000001111: open-extension(sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1022 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1156, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1022 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  Core.mk_realises 7868416 (dec_false fact1156) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178) (dec_true fact1179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1022 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1180, realises1022⟩
-- 10000000000010000001111: sum(nat-two-tops-alexandrov, open-extension(product(metric-fan, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1023 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1190, fact1192, fact1194, fact1196, fact1198, fact1200, fact1202, fact1204, fact1206, fact1208, fact1209, fact1210, fact1212, fact1214, fact1216, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1023 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  Core.mk_realises 7868417 (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1190) (dec_false fact1192) (dec_false fact1194) (dec_false fact1196) (dec_false fact1198) (dec_true fact1200) (dec_false fact1202) (dec_false fact1204) (dec_false fact1206) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1212) (dec_true fact1214) (dec_true fact1216) (dec_true fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1023 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1220, realises1023⟩
-- 00001110000010000001111: open-extension(sum(metric-fan, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1026 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1221, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1026 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  Core.mk_realises 7868528 (dec_false fact1221) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_true fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_true fact1242) (dec_true fact1243) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1026 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1245, realises1026⟩
-- 10001110000010000001111: open-extension(sum(metric-fan, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1027 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1246, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1027 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  Core.mk_realises 7868529 (dec_true fact1246) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_true fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_true fact1267) (dec_true fact1268) (dec_true fact1269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1027 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1270, realises1027⟩
-- 00000000111101100001111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1039 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1281, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1039 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  Core.mk_realises 7892736 (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_true fact1281) (dec_true fact1283) (dec_true fact1284) (dec_false fact1285) (dec_true fact1286) (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_true fact1293) (dec_true fact1294) (dec_true fact1295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1039 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1296, realises1039⟩
-- 10000001111101100001111: sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1041 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1297, Shared03.fact955, Shared03.fact941, Shared03.fact956, Shared03.fact937, Shared03.fact957, Shared03.fact952, fact1298, Shared03.fact949, fact1280, fact1282, Shared03.fact934, Shared03.fact930, Shared03.fact943, Shared03.fact932, Shared03.fact928, Shared03.fact945, Shared03.fact958, Shared03.fact938, Shared03.fact936, Shared03.fact940, Shared03.fact951, Shared03.fact926⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1041 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  Core.mk_realises 7892865 (dec_true fact1297) (dec_false Shared03.fact955) (dec_false Shared03.fact941) (dec_false Shared03.fact956) (dec_false Shared03.fact937) (dec_false Shared03.fact957) (dec_false Shared03.fact952) (dec_true fact1298) (dec_true Shared03.fact949) (dec_true fact1280) (dec_true fact1282) (dec_true Shared03.fact934) (dec_false Shared03.fact930) (dec_true Shared03.fact943) (dec_true Shared03.fact932) (dec_false Shared03.fact928) (dec_false Shared03.fact945) (dec_false Shared03.fact958) (dec_false Shared03.fact938) (dec_true Shared03.fact936) (dec_true Shared03.fact940) (dec_true Shared03.fact951) (dec_true Shared03.fact926)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1041 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared03.fact954, realises1041⟩
-- 00000000111111100001111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1054 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1022, fact1024, fact1026, fact1028, fact1030, fact1032, fact1034, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1044, fact1307, fact1047, fact1308, fact1050, fact1052, fact1054, fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1054 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  Core.mk_realises 7896832 (dec_false fact1022) (dec_false fact1024) (dec_false fact1026) (dec_false fact1028) (dec_false fact1030) (dec_false fact1032) (dec_false fact1034) (dec_false fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_false fact1044) (dec_false fact1307) (dec_false fact1047) (dec_false fact1308) (dec_true fact1050) (dec_true fact1052) (dec_true fact1054) (dec_true fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1054 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1058, realises1054⟩
-- 10000001111111100001111: sum(poset-two-zeros, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1056 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1056 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  Core.mk_realises 7896961 (dec_true fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319) (dec_true fact1320) (dec_true fact1321) (dec_true fact1322) (dec_true fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1056 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1332, realises1056⟩
-- 00000000000000010001111: sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1058 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1334, fact1336, fact1338, fact1340, fact1342, fact1344, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1356, fact1357, fact1359, fact1360, fact1362, fact1364, fact1366, fact1368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1058 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  Core.mk_realises 7897088 (dec_false fact1334) (dec_false fact1336) (dec_false fact1338) (dec_false fact1340) (dec_false fact1342) (dec_false fact1344) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1356) (dec_false fact1357) (dec_false fact1359) (dec_false fact1360) (dec_true fact1362) (dec_true fact1364) (dec_true fact1366) (dec_true fact1368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1058 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1370, realises1058⟩
-- 10000000000000010001111: sum(metric-fan, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1059 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1059 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  Core.mk_realises 7897089 (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390) (dec_true fact1391) (dec_true fact1392) (dec_true fact1393)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1059 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1394, realises1059⟩
-- 00001110000000010001111: sum(metric-fan, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1062 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1062 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  Core.mk_realises 7897200 (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416) (dec_true fact1417)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1062 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1418, realises1062⟩
-- 00000000000010010001111: open-extension(sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1065 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1419, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1065 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  Core.mk_realises 7901184 (dec_false fact1419) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_true fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1065 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1443, realises1065⟩
-- 10000000000010010001111: open-extension(sum(metric-fan, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1066 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1444, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1066 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  Core.mk_realises 7901185 (dec_true fact1444) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1066 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1468, realises1066⟩
-- 00001110000010010001111: open-extension(sum(metric-fan, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1069 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1469, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1069 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  Core.mk_realises 7901296 (dec_false fact1469) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1069 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1493, realises1069⟩
-- 10001110000010010001111: open-extension(metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1070 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) := ⟨fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1070 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)) = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  Core.mk_realises 7901297 (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1070 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MetricFan)), inferInstance, fact1517, realises1070⟩
-- 00000000111101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1081 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1518, fact1519, fact1520, fact1521, fact1523, fact1525, fact1527, fact1528, fact1530, fact1532, fact1534, fact1536, fact1538, fact1540, fact1542, fact1544, fact1546, fact1547, fact1548, fact1550, fact1552, fact1554, fact1556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1081 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  Core.mk_realises 7925504 (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1523) (dec_false fact1525) (dec_false fact1527) (dec_false fact1528) (dec_true fact1530) (dec_true fact1532) (dec_true fact1534) (dec_true fact1536) (dec_false fact1538) (dec_true fact1540) (dec_true fact1542) (dec_true fact1544) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1550) (dec_true fact1552) (dec_true fact1554) (dec_true fact1556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1081 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1558, realises1081⟩
-- 10000001111101110001111: sum(khalimsky-line, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1083 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1559, fact1560, fact1561, fact1562, fact1522, fact1524, fact1526, fact1563, fact1529, fact1531, fact1533, fact1535, fact1537, fact1539, fact1541, fact1543, fact1545, fact1564, fact1565, fact1549, fact1551, fact1553, fact1555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1083 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  Core.mk_realises 7925633 (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1522) (dec_false fact1524) (dec_false fact1526) (dec_true fact1563) (dec_true fact1529) (dec_true fact1531) (dec_true fact1533) (dec_true fact1535) (dec_false fact1537) (dec_true fact1539) (dec_true fact1541) (dec_true fact1543) (dec_false fact1545) (dec_false fact1564) (dec_false fact1565) (dec_true fact1549) (dec_true fact1551) (dec_true fact1553) (dec_true fact1555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1083 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1557, realises1083⟩
-- 00000000111111110001111: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1095 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1566, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1095 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  Core.mk_realises 7929600 (dec_false fact1566) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1095 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1591, realises1095⟩
-- 10000001111111110001111: open-extension(sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1097 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1592, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1097 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  Core.mk_realises 7929729 (dec_true fact1592) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_true fact1601) (dec_true fact1602) (dec_true fact1603) (dec_true fact1604) (dec_true fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1097 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1617, realises1097⟩
-- 10000001011111111001111: nat-upper-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1107 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (Countable (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) := ⟨Shared03.fact287, Shared03.fact289, Shared03.fact277, Shared03.fact290, Shared03.fact272, Shared03.fact291, Shared03.fact285, Shared03.fact259, Shared03.fact280, Shared03.fact261, Shared03.fact264, Shared03.fact270, Shared03.fact267, Shared03.fact278, Shared03.fact269, Shared03.fact266, Shared03.fact279, Shared03.fact292, Shared03.fact274, Shared03.fact271, Shared03.fact276, Shared03.fact282, Shared03.fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1107 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace) = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  Core.mk_realises 7995009 (dec_true Shared03.fact287) (dec_false Shared03.fact289) (dec_false Shared03.fact277) (dec_false Shared03.fact290) (dec_false Shared03.fact272) (dec_false Shared03.fact291) (dec_false Shared03.fact285) (dec_true Shared03.fact259) (dec_false Shared03.fact280) (dec_true Shared03.fact261) (dec_true Shared03.fact264) (dec_true Shared03.fact270) (dec_true Shared03.fact267) (dec_true Shared03.fact278) (dec_true Shared03.fact269) (dec_true Shared03.fact266) (dec_true Shared03.fact279) (dec_false Shared03.fact292) (dec_false Shared03.fact274) (dec_true Shared03.fact271) (dec_true Shared03.fact276) (dec_true Shared03.fact282) (dec_true Shared03.fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace), inferInstance, Shared03.fact288, realises1107⟩
-- 00000000111111111001111: sum(nat-top-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1108 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1333, fact1335, fact1337, fact1339, fact1341, fact1343, fact1345, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1355, fact1626, fact1358, fact1627, fact1361, fact1363, fact1365, fact1367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1108 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  Core.mk_realises 7995136 (dec_false fact1333) (dec_false fact1335) (dec_false fact1337) (dec_false fact1339) (dec_false fact1341) (dec_false fact1343) (dec_false fact1345) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_true fact1355) (dec_true fact1626) (dec_false fact1358) (dec_false fact1627) (dec_true fact1361) (dec_true fact1363) (dec_true fact1365) (dec_true fact1367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1369, realises1108⟩
-- 00001110111111111001111: nat-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1109 : (¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T1Space TopologyByExample.NatTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T2Space TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace) ∧ (CompactSpace TopologyByExample.NatTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTopScottSpace) ∧ (PrespectralSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(Finite TopologyByExample.NatTopScottSpace)) ∧ (Countable TopologyByExample.NatTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.NatTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.NatTopScottSpace) ∧ (BaireSpace TopologyByExample.NatTopScottSpace) := ⟨Shared03.fact123, Shared03.fact603, Shared03.fact598, Shared03.fact605, Shared03.fact370, Shared03.fact372, Shared03.fact371, Shared03.fact366, Shared02.fact440, Shared03.fact66, Shared03.fact67, Shared03.fact69, Shared03.fact54, Shared03.fact68, Shared03.fact378, Shared03.fact889, Shared03.fact53, Shared03.fact609, Shared03.fact595, Shared03.fact81, Shared03.fact385, Shared03.fact384, Shared02.fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1109 : Core.studyRow (TopologyByExample.NatTopScottSpace) = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  Core.mk_realises 7995248 (dec_false Shared03.fact123) (dec_false Shared03.fact603) (dec_false Shared03.fact598) (dec_false Shared03.fact605) (dec_true Shared03.fact370) (dec_true Shared03.fact372) (dec_true Shared03.fact371) (dec_false Shared03.fact366) (dec_true Shared02.fact440) (dec_true Shared03.fact66) (dec_true Shared03.fact67) (dec_true Shared03.fact69) (dec_true Shared03.fact54) (dec_true Shared03.fact68) (dec_true Shared03.fact378) (dec_true Shared03.fact889) (dec_true Shared03.fact53) (dec_false Shared03.fact609) (dec_false Shared03.fact595) (dec_true Shared03.fact81) (dec_true Shared03.fact385) (dec_true Shared03.fact384) (dec_true Shared02.fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTopScottSpace), inferInstance, Shared03.fact129, realises1109⟩
-- 10000001111111111001111: nat-two-tops-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1110 : (TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(T1Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(T2Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (CompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(Finite TopologyByExample.NatTwoTopsAlexSpace)) ∧ (Countable TopologyByExample.NatTwoTopsAlexSpace) ∧ (FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (BaireSpace TopologyByExample.NatTwoTopsAlexSpace) := ⟨Shared03.fact254, Shared03.fact255, Shared03.fact248, Shared03.fact256, Shared03.fact245, Shared03.fact252, Shared03.fact253, Shared03.fact234, Shared03.fact249, Shared03.fact235, Shared03.fact237, Shared03.fact243, Shared03.fact240, Shared03.fact242, Shared03.fact241, Shared03.fact239, Shared03.fact238, Shared03.fact258, Shared03.fact246, Shared03.fact244, Shared03.fact247, Shared03.fact250, Shared03.fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1110 : Core.studyRow (TopologyByExample.NatTwoTopsAlexSpace) = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  Core.mk_realises 7995265 (dec_true Shared03.fact254) (dec_false Shared03.fact255) (dec_false Shared03.fact248) (dec_false Shared03.fact256) (dec_false Shared03.fact245) (dec_false Shared03.fact252) (dec_false Shared03.fact253) (dec_true Shared03.fact234) (dec_true Shared03.fact249) (dec_true Shared03.fact235) (dec_true Shared03.fact237) (dec_true Shared03.fact243) (dec_true Shared03.fact240) (dec_true Shared03.fact242) (dec_true Shared03.fact241) (dec_true Shared03.fact239) (dec_true Shared03.fact238) (dec_false Shared03.fact258) (dec_false Shared03.fact246) (dec_true Shared03.fact244) (dec_true Shared03.fact247) (dec_true Shared03.fact250) (dec_true Shared03.fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTwoTopsAlexSpace), inferInstance, Shared03.fact251, realises1110⟩
-- 11111110000000010101111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1111 : (TopologyByExample.TDSpace TopologyByExample.MetricFan) ∧ (T1Space TopologyByExample.MetricFan) ∧ (TopologyByExample.KCSpace TopologyByExample.MetricFan) ∧ (T2Space TopologyByExample.MetricFan) ∧ (TopologyByExample.DSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.SoberSpace TopologyByExample.MetricFan) ∧ (¬(AlexandrovDiscrete TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (¬(PrespectralSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MetricFan) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan)) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (¬(Finite TopologyByExample.MetricFan)) ∧ (Countable TopologyByExample.MetricFan) ∧ (FirstCountableTopology TopologyByExample.MetricFan) ∧ (SecondCountableTopology TopologyByExample.MetricFan) ∧ (BaireSpace TopologyByExample.MetricFan) := ⟨Shared01.fact445, Shared01.fact441, Shared01.fact433, Shared01.fact432, Shared01.fact442, Shared01.fact448, Shared01.fact438, Shared01.fact425, Shared01.fact446, Shared01.fact428, Shared01.fact427, Shared01.fact439, Shared01.fact436, Shared01.fact424, Shared01.fact437, Shared01.fact434, Shared01.fact444, fact1628, Shared01.fact443, Shared01.fact440, fact906, fact908, Shared01.fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1111 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  Core.mk_realises 8028287 (dec_true Shared01.fact445) (dec_true Shared01.fact441) (dec_true Shared01.fact433) (dec_true Shared01.fact432) (dec_true Shared01.fact442) (dec_true Shared01.fact448) (dec_true Shared01.fact438) (dec_false Shared01.fact425) (dec_false Shared01.fact446) (dec_false Shared01.fact428) (dec_false Shared01.fact427) (dec_false Shared01.fact439) (dec_false Shared01.fact436) (dec_false Shared01.fact424) (dec_false Shared01.fact437) (dec_true Shared01.fact434) (dec_false Shared01.fact444) (dec_true fact1628) (dec_false Shared01.fact443) (dec_true Shared01.fact440) (dec_true fact906) (dec_true fact908) (dec_true Shared01.fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, Shared01.fact447, realises1111⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
